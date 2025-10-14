import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty/src/core/theme/theme_provider.dart';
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
    ref.listen(characterProvider, (prev, next) {
      ScaffoldMessenger.of(context).removeCurrentSnackBar();
      if (next.errorMessage != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.errorMessage!)));
      }
    });

    final state = ref.watch(characterProvider);
    final isDark = ref.watch(themeProvider) == ThemeMode.dark;

    if (state.characters.isEmpty && state.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Персонажи Рика и Морти',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              color:
                  isDark
                      ? Colors.black.withAlpha((0.1 * 255).round())
                      : Colors.white.withAlpha((0.1 * 255).round()),
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(themeProvider.notifier).togle();
            },
            icon: Icon(
              isDark ? Icons.dark_mode : Icons.light_mode,
              color:
                  isDark
                      ? const Color.fromARGB(255, 255, 240, 153)
                      : const Color.fromARGB(255, 237, 186, 1),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.only(
              top: kToolbarHeight + 24,
              bottom: 80,
            ),
            itemCount: state.characters.length + (state.isLoading ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= state.characters.length) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              final character = state.characters[index];
              return CharacterCard(character: character);
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
