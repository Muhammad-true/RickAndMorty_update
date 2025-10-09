import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:rick_and_morty/src/core/graphql/graphql_client.dart';

final graphqlClinetProvider = Provider<ValueNotifier<GraphQLClient>>((ref) {
  return client;
});

class ChracterState {
  final List<dynamic> characters;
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
    List<dynamic>? characters,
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

  CharacterNotifier(this._ref) : super(ChracterState()) {
    fetchFirstPage();
  }

  Future<void> fetchFirstPage() async {
    state = state.copyWith(isLoading: true, hasMore: true, clearErrror: true);
    final characters = await _fetchCharacters(1);

    state = state.copyWith(
      characters: characters,
      nextPage: 2,
      hasMore: characters.isNotEmpty,
      isLoading: false,
    );
  }

  Future<void> fetchNextPage() async {
    if (state.isLoading || !state.hasMore) return;
    state = state.copyWith(isLoading: true, clearErrror: true);
    final newCharacters = await _fetchCharacters(state.nextPage);
    if (newCharacters.isNotEmpty) {
      state = state.copyWith(
        characters: [...state.characters, ...newCharacters],
        nextPage: state.nextPage + 1,
        isLoading: false,
      );
    } else {
      state = state.copyWith(isLoading: false, hasMore: false);
    }
  }

  Future<List<dynamic>> _fetchCharacters(int page) async {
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
        return [];
      }
      final bool hasnextPage =
          result.data?['characters']?['info']?['next'] != null;
      if (!hasnextPage) state = state.copyWith(hasMore: false);
      final characters = result.data?['characters']?['results'] ?? [];
      return characters;
    } catch (e) {
      debugPrint('Критичиская ошибка запроса: $e');
      state = state.copyWith(
        errorMassage: "Ошибка сети.Попрубуйте позже.",
        isLoading: false,
      );
      return [];
    }
  }
}

final characterProvider =
    StateNotifierProvider<CharacterNotifier, ChracterState>(
      (ref) => CharacterNotifier(ref),
    );
