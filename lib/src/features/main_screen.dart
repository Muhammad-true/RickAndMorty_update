import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty/src/core/theme/theme_provider.dart';
import 'package:rick_and_morty/src/features/characters/presentation/characters_screen.dart';
import 'package:rick_and_morty/src/features/favorites/presentation/favorites_screen.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  int _selectIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    CharactersScreen(),
    FavoritesScreen(),
  ];

  void _onItemTap(int index) {
    HapticFeedback.lightImpact();
    setState(() => _selectIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ref.watch(themeProvider) == ThemeMode.dark;

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors:
                    isDark
                        ? const [
                          Color(0xFF1B1F3B),
                          Color(0xFF3A0CA3),
                          Color(0xFF4361EE),
                          Color(0xFF4CC9F0),
                        ]
                        : const [
                          Color.fromARGB(255, 143, 209, 253),
                          Color.fromARGB(255, 255, 222, 124),
                          Color.fromARGB(255, 255, 235, 175),
                          Color.fromARGB(255, 236, 248, 218),
                        ],
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors:
                      isDark
                          ? [
                            Colors.black.withOpacity(0.6),
                            Colors.transparent,
                            Colors.black.withOpacity(0.4),
                          ]
                          : [
                            Colors.white.withOpacity(0.2),
                            Colors.transparent,
                            Colors.black.withOpacity(0.1),
                          ],
                ),
              ),
            ),
          ),

          IndexedStack(index: _selectIndex, children: _widgetOptions),

          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Colors.white.withOpacity(0.2)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: BottomNavigationBar(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    type: BottomNavigationBarType.fixed,
                    selectedItemColor: Theme.of(context).colorScheme.primary,
                    unselectedItemColor: Colors.white60,
                    selectedLabelStyle: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
                    unselectedLabelStyle: const TextStyle(
                      fontFamily: 'Poppins',
                    ),
                    items: const [
                      BottomNavigationBarItem(
                        icon: Icon(Icons.group),
                        label: 'Персонажи',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.star),
                        label: 'Избранное',
                      ),
                    ],
                    currentIndex: _selectIndex,
                    onTap: _onItemTap,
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
