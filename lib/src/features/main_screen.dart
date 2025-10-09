import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty/src/features/characters/presentation/characters_screen.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  int _selectIndex = 0;

  static List<Widget> _widgetOptions = <Widget>[
    CharactersScreen(),
    Scaffold(
      appBar: AppBar(title: Text('Избранное')),
      body: Center(child: Text('Страница избранное')),
    ),
  ];

  void _onItemTap(int index) {
    setState(() {
      _selectIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectIndex, children: _widgetOptions),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: 'Персонажи',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_border),
            label: 'Избранное',
          ),
        ],
        currentIndex: _selectIndex,
        onTap: _onItemTap,
      ),
    );
  }
}
