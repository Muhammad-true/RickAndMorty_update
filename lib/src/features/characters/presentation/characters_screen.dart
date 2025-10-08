import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty/src/features/characters/application/characters_providers.dart';

class CharactersScreen extends ConsumerWidget {
  const CharactersScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final characterAsyncValue = ref.watch(charactersProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Персонажи Рика и Морти')),
      body: characterAsyncValue.when(
        data: (chracters) {
          return ListView.builder(
            itemCount: chracters.length,
            itemBuilder: (context, index) {
              final character = chracters[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(character['image']),
                ),
                title: Text(character['name']),
              );
            },
          );
        },
        error: (err, stack) => Center(child: Text('Ошибка : $err')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
