import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:rick_and_morty/src/core/graphql/graphql_client.dart';

final graphqlClinetProvider = Provider<ValueNotifier<GraphQLClient>>((ref) {
  return client;
});

final charactersProvider = FutureProvider.autoDispose<List<dynamic>>((
  ref,
) async {
  final client = ref.watch(graphqlClinetProvider).value;
  final query = gql(r''' query GetCharacters($page:Int!){
  characters(page:$page){
  results{
            id
            name
            image
          }
       }
     }
  ''');
  final options = QueryOptions(document: query, variables: const {'page': 1});
  final result = await client.query(options);
  if (result.hasException) {
    throw result.exception!;
  }
  return result.data?['characters']['results'] as List<dynamic>;
});
