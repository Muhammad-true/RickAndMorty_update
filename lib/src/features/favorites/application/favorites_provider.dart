import 'package:flutter_riverpod/legacy.dart';
import 'package:hive/hive.dart';

class FavoritesNotifier extends StateNotifier<Set<int>> {
  late final Box<int> _favoritesBox;

  FavoritesNotifier() : super({}) {
    _favoritesBox = Hive.box<int>('favorites');
    state = _favoritesBox.values.toSet();
  }

  void toggleFavorite(int characterId) {
    if (state.contains(characterId)) {
      _favoritesBox.delete(characterId);
      state = state.where((id) => id != characterId).toSet();
    } else {
      _favoritesBox.put(characterId, characterId);
      state = {...state, characterId};
    }
  }
}

final favoritesProvider = StateNotifierProvider<FavoritesNotifier, Set<int>>((
  ref,
) {
  return FavoritesNotifier();
});
