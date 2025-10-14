import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:rick_and_morty/src/features/characters/domain/character.dart';
import 'package:rick_and_morty/src/features/characters/presentation/character_card.dart';
import 'package:rick_and_morty/src/features/favorites/application/favorites_provider.dart';
import 'package:rick_and_morty/src/features/favorites/application/sort_provider.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteIds = ref.watch(favoritesProvider);
    final characterBox = Hive.box<Character>('characters');
    final sortType = ref.watch(sortProvider);

    final favoriteCharacters =
        characterBox.values
            .where((character) => favoriteIds.contains(character.id))
            .toList();

    IconData getSortIcon() {
      switch (sortType) {
        case SortTipe.byNameAsc:
          return Icons.arrow_downward;
        case SortTipe.byNameDesc:
          return Icons.arrow_upward;
        case SortTipe.none:
          return Icons.sort_by_alpha;
      }
    }

    switch (sortType) {
      case SortTipe.byNameAsc:
        favoriteCharacters.sort((a, b) => a.name.compareTo(b.name));
        break;
      case SortTipe.byNameDesc:
        favoriteCharacters.sort((a, b) => b.name.compareTo(a.name));
        break;
      case SortTipe.none:
        break;
    }

    if (favoriteCharacters.isEmpty) {
      return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: const Text(
            'Избранное',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(33, 0, 0, 0),
          elevation: 0,
          flexibleSpace: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(color: Colors.black.withOpacity(0.1)),
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {
                final currentSort = ref.read(sortProvider);
                SortTipe nextSort;
                if (currentSort == SortTipe.none) {
                  nextSort = SortTipe.byNameAsc;
                } else if (currentSort == SortTipe.byNameAsc) {
                  nextSort = SortTipe.byNameDesc;
                } else {
                  nextSort = SortTipe.none;
                }
                ref.read(sortProvider.notifier).state = nextSort;
              },
              icon: Icon(getSortIcon()),
            ),
          ],
        ),
        body: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                padding: const EdgeInsets.all(24),
                margin: const EdgeInsets.symmetric(horizontal: 32),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(45, 151, 133, 133),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.star,
                      color: Color.fromARGB(212, 255, 225, 0),
                      size: 64,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Вы еще не добавили персонажи.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(36, 10, 10, 10),
                        foregroundColor: const Color.fromARGB(
                          255,
                          241,
                          241,
                          241,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text('Повторить'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Избранное',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(33, 0, 0, 0),
        elevation: 0,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(color: Colors.black.withOpacity(0.1)),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              final currentSort = ref.read(sortProvider);
              SortTipe nextSort;
              if (currentSort == SortTipe.none) {
                nextSort = SortTipe.byNameAsc;
              } else if (currentSort == SortTipe.byNameAsc) {
                nextSort = SortTipe.byNameDesc;
              } else {
                nextSort = SortTipe.none;
              }
              ref.read(sortProvider.notifier).state = nextSort;
            },
            icon: Icon(getSortIcon()),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: kToolbarHeight + 24, bottom: 80),
        itemCount: favoriteCharacters.length,
        physics: const BouncingScrollPhysics(),
        clipBehavior: Clip.hardEdge,
        itemBuilder: (context, index) {
          final character = favoriteCharacters[index];
          final isFav = ref.watch(favoritesProvider).contains(character.id);
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder:
                (child, animation) => SizeTransition(
                  sizeFactor: animation,
                  axis: Axis.vertical,
                  child: child,
                ),
            child: CharacterCard(
              key: ValueKey(character.id),
              character: character,
              isFavorite: isFav,
              onFavoriteToggle:
                  () => ref
                      .read(favoritesProvider.notifier)
                      .toggleFavorite(character.id),
            ),
          );
        },
      ),
    );
  }
}
