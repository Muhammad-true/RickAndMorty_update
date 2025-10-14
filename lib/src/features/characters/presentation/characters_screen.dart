import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty/src/core/theme/theme_provider.dart';
import 'package:rick_and_morty/src/features/characters/application/characters_providers.dart';
import 'package:rick_and_morty/src/features/characters/presentation/character_card.dart';
import 'package:rick_and_morty/src/features/favorites/application/favorites_provider.dart';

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
    final state = ref.watch(characterProvider);
    final isDark = ref.watch(themeProvider) == ThemeMode.dark;

    if (state.characters.isEmpty) {
      if (state.isLoading) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      } else if (state.errorMessage != null) {
        return Scaffold(
          body: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors:
                        isDark
                            ? [
                              const Color(0xFF1B1F3B),
                              const Color(0xFF3A0CA3),
                              const Color(0xFF4361EE),
                              const Color(0xFF4CC9F0),
                            ]
                            : [
                              const Color.fromARGB(255, 143, 209, 253),
                              const Color.fromARGB(255, 255, 222, 124),
                              const Color.fromARGB(255, 255, 235, 175),
                              const Color.fromARGB(255, 236, 248, 218),
                            ],
                  ),
                ),
              ),
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      margin: const EdgeInsets.symmetric(horizontal: 32),
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.wifi_off,
                            color: Colors.white,
                            size: 48,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Локально пусто и нет интернета',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            state.errorMessage!,
                            style: const TextStyle(color: Colors.white70),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.redAccent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              ref
                                  .read(characterProvider.notifier)
                                  .fetchNextPage();
                            },
                            child: const Text('Повторить'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Персонажи Рика и Морти',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(33, 0, 0, 0),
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
            physics: const BouncingScrollPhysics(),
            clipBehavior: Clip.hardEdge,
            itemBuilder: (context, index) {
              if (index >= state.characters.length) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              final character = state.characters[index];
              final isFav = ref.watch(favoritesProvider).contains(character.id);
              return CharacterCard(
                character: character,
                isFavorite: isFav,
                onFavoriteToggle:
                    () => ref
                        .read(favoritesProvider.notifier)
                        .toggleFavorite(character.id),
              );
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
