import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty/src/features/characters/application/characters_providers.dart';
import 'package:rick_and_morty/src/features/characters/presentation/character_card.dart';

class CharactersScreen extends ConsumerStatefulWidget {
  const CharactersScreen({super.key});

  @override
  ConsumerState<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends ConsumerState<CharactersScreen> {
  final _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.extentAfter < 300) {
      ref.read(characterProvider.notifier).fetchNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(characterProvider, (previos, next) {
      ScaffoldMessenger.of(context).removeCurrentSnackBar();
      if (next.errorMessage != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.errorMessage!)));
      }
    });
    final state = ref.watch(characterProvider);

    if (state.characters.isEmpty && state.isLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(title: Text('Персонажи Рика и Морти')),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: state.characters.length + (state.isLoading ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= state.characters.length) {
            return state.isLoading
                ? const Center(child: CircularProgressIndicator())
                : const SizedBox.shrink();
          }
          final character = state.characters[index];
          return CharacterCard(character: character);
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
