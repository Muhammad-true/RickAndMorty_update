import 'package:rick_and_morty/src/features/characters/domain/character.dart';

class ChracterState {
  final List<Character> characters;
  final int nextPage;
  final bool isLoading;
  final bool hasMore;
  final String? errorMessage;

  ChracterState({
    this.characters = const [],
    this.nextPage = 1,
    this.isLoading = false,
    this.hasMore = true,
    this.errorMessage,
  });

  ChracterState copyWith({
    List<Character>? characters,
    int? nextPage,
    bool? isLoading,
    bool? hasMore,
    String? errorMassage,
    bool clearErrror = false,
  }) {
    return ChracterState(
      characters: characters ?? this.characters,
      nextPage: nextPage ?? this.nextPage,
      isLoading: isLoading ?? this.isLoading,
      hasMore: hasMore ?? this.hasMore,
      errorMessage: clearErrror ? null : errorMassage ?? errorMessage,
    );
  }
}
