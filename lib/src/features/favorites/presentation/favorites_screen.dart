import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:rick_and_morty/src/features/characters/domain/character.dart';
import 'package:rick_and_morty/src/features/characters/presentation/character_card.dart';
import 'package:rick_and_morty/src/features/favorites/application/favorites_provider.dart';
import 'package:rick_and_morty/src/features/favorites/application/sort_provider.dart';

class FavoritesScreen extends ConsumerStatefulWidget {
  const FavoritesScreen({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  List<Character> _favoriteCharacters = [];

  @override
  void initState() {
    super.initState();
    final characterBox = Hive.box<Character>('characters');
    final favoriteIds = ref.read(favoritesProvider);
    _favoriteCharacters =
        characterBox.values.where((c) => favoriteIds.contains(c.id)).toList();
  }

  void _removeFavorite(Character character, int index) {
    ref.read(favoritesProvider.notifier).toggleFavorite(character.id);
    _listKey.currentState?.removeItem(
      index,
      (context, animation) => SizeTransition(
        sizeFactor: animation,
        child: CharacterCard(character: character),
      ),
      duration: const Duration(milliseconds: 300),
    );
    _favoriteCharacters.removeAt(index);
  }

  @override
  Widget build(BuildContext context) {
    final favoriteIds = ref.watch(favoritesProvider);
    final characterBox = Hive.box<Character>('characters');
    final sortType = ref.watch(sortProvider);

    _favoriteCharacters =
        characterBox.values.where((c) => favoriteIds.contains(c.id)).toList();

    switch (sortType) {
      case SortTipe.byNameAsc:
        _favoriteCharacters.sort((a, b) => a.name.compareTo(b.name));
        break;
      case SortTipe.byNameDesc:
        _favoriteCharacters.sort((a, b) => b.name.compareTo(a.name));
        break;
      case SortTipe.none:
        break;
    }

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

    if (_favoriteCharacters.isEmpty) {
      return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: const Text(
            'Избранное',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          flexibleSpace: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                color: Colors.black.withAlpha((0.1 * 255).round()),
              ),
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
        body: const Center(
          child: Text(
            'Вы ещё никого не добавили в избранное',
            style: TextStyle(fontSize: 18, color: Colors.white70),
            textAlign: TextAlign.center,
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
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              color: Colors.black.withAlpha((0.35 * 255).round()),
            ),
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
      body: AnimatedList(
        key: _listKey,
        padding: const EdgeInsets.only(top: kToolbarHeight + 24, bottom: 80),
        initialItemCount: _favoriteCharacters.length,
        itemBuilder: (context, index, animation) {
          final character = _favoriteCharacters[index];
          return SizeTransition(
            sizeFactor: animation,
            child: CharacterCard(
              character: character,
              onFavoriteTap: () => _removeFavorite(character, index),
            ),
          );
        },
      ),
    );
  }
}
