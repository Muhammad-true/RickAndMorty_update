import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:hive/hive.dart';
import 'package:rick_and_morty/src/core/graphql/graphql_client.dart';
import 'package:rick_and_morty/src/features/characters/domain/character.dart';

final graphqlClinetProvider = Provider<ValueNotifier<GraphQLClient>>((ref) {
  return client;
});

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
      errorMessage: clearErrror ? null : errorMassage ?? this.errorMessage,
    );
  }
}

class CharacterNotifier extends StateNotifier<ChracterState> {
  final Ref _ref;
  late final Box<Character> _characterBox;
  CharacterNotifier(this._ref) : super(ChracterState()) {
    _characterBox = Hive.box<Character>('characters');
    fetchFirstPage();
  }

  Future<void> fetchFirstPage() async {
    if (_characterBox.isNotEmpty) {
      state = state.copyWith(
        characters: _characterBox.values.toList(),
        isLoading: false,
        nextPage: (_characterBox.length / 20).ceil() + 1,
      );
    } else {
      state = state.copyWith(isLoading: true, hasMore: true, clearErrror: true);
      await _fetchCharacters(1);
    }
  }

  Future<void> fetchNextPage() async {
    if (state.isLoading || !state.hasMore) return;
    state = state.copyWith(isLoading: true, clearErrror: true);
    await _fetchCharacters(state.nextPage);
  }

  Future<void> _fetchCharacters(int page) async {
    final client = _ref.read(graphqlClinetProvider).value;
    final query = gql(r''' query GetCharacters($page: Int!){
  characters(page:$page){
  info{next}
  results{
            id
            name
            image
            status
          }
       }
     }
  ''');
    final options = QueryOptions(document: query, variables: {'page': page});
    try {
      final result = await client.query(options);
      if (result.hasException) {
        final error = result.exception.toString();
        debugPrint('GraphQL ошибка : $error');
        state = state.copyWith(
          errorMassage: 'Не удалось загрузить данные.Проверьте интернет.',
          isLoading: false,
        );
        return;
      }

      final List<dynamic> characters =
          result.data?['characters']?['results'] ?? [];
      final List<Character> newCharacter =
          characters.map((json) => Character.fromJson(json)).toList();
      for (var char in newCharacter) {
        await _characterBox.put(char.id, char);
      }
      final bool hasnextPage =
          result.data?['characters']?['info']?['next'] != null;
      state = state.copyWith(
        characters: _characterBox.values.toList(),
        nextPage: page + 1,
        isLoading: false,
        hasMore: hasnextPage,
      );
    } catch (e) {
      debugPrint('Критичиская ошибка запроса: $e');
      state = state.copyWith(
        errorMassage: "Ошибка сети.Попрубуйте позже.",
        isLoading: false,
      );
    }
  }
}

final characterProvider =
    StateNotifierProvider<CharacterNotifier, ChracterState>(
      (ref) => CharacterNotifier(ref),
    );
