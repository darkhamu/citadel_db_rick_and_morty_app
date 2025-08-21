import 'package:flutter/material.dart';
import 'package:rick_and_morty/generated/l10n.dart';
import 'package:rick_and_morty/widgets/characters_list_screen.dart';
import 'package:rick_and_morty/widgets/favorites_characters_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedPage = 0;

  void onSelectTab(int index) {
    if (_selectedPage == index) return;
    setState(() {
      _selectedPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/background.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: IndexedStack(
            index: _selectedPage,
            children: [
              const CharactersListScreen(),
              const FavoritesCharactersScreen(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPage,
        items: [
          BottomNavigationBarItem(
            activeIcon: const Icon(Icons.person),
            icon: const Icon(Icons.person_outline),
            label: S.of(context).characters,
          ),
          BottomNavigationBarItem(
            activeIcon: const Icon(Icons.star),
            icon: const Icon(Icons.star_border),
            label: S.of(context).favorite,
          ),
        ],
        onTap: onSelectTab,
      ),
    );
  }
}
