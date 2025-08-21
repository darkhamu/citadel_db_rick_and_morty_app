import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:rick_and_morty/blocs/favorites_bloc.dart';
import 'package:rick_and_morty/generated/l10n.dart';
import 'package:rick_and_morty/theme/theme.dart';
import 'package:rick_and_morty/widgets/character_card_widget.dart';

class FavoritesCharactersScreen extends StatefulWidget {
  const FavoritesCharactersScreen({super.key});

  @override
  State<FavoritesCharactersScreen> createState() =>
      _FavoritesCharactersScreenState();
}

class _FavoritesCharactersScreenState extends State<FavoritesCharactersScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  List favorites = [];
  String _sortField = 'name';
  bool _ascending = true;

  void _sortFavorites() {
    setState(() {
      favorites.sort((a, b) {
        final aValue = _getFieldValue(a, _sortField);
        final bValue = _getFieldValue(b, _sortField);
        if (_ascending) {
          return aValue.compareTo(bValue);
        } else {
          return bValue.compareTo(aValue);
        }
      });
    });
  }

  dynamic _getFieldValue(dynamic character, String field) {
    switch (field) {
      case 'name':
        return character.name.toLowerCase();
      case 'status':
        return character.status.toLowerCase();
      case 'species':
        return character.species.toLowerCase();
      case 'gender':
        return character.gender.toLowerCase();
      default:
        return '';
    }
  }

  void _showSortMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black87,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                S.of(context).sort_by_name,
                style: const TextStyle(color: Colors.white),
              ),
              onTap: () {
                _sortField = 'name';
                _sortFavorites();
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text(
                S.of(context).sort_by_status,
                style: const TextStyle(color: Colors.white),
              ),
              onTap: () {
                _sortField = 'status';
                _sortFavorites();
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text(
                S.of(context).sort_by_species,
                style: const TextStyle(color: Colors.white),
              ),
              onTap: () {
                _sortField = 'species';
                _sortFavorites();
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text(
                S.of(context).sort_by_gender,
                style: const TextStyle(color: Colors.white),
              ),
              onTap: () {
                _sortField = 'gender';
                _sortFavorites();
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text(
                _ascending ? S.of(context).descending : S.of(context).ascending,
                style: const TextStyle(color: Colors.white),
              ),
              onTap: () {
                _ascending = !_ascending;
                _sortFavorites();
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          BlocConsumer<FavoritesBloc, FavoritesState>(
            listener: (context, state) {
              if (state is FavoritesLoaded) {
                final newList = state.favorites;
                for (int i = 0; i < favorites.length; i++) {
                  if (!newList.contains(favorites[i])) {
                    final removedItem = favorites.removeAt(i);
                    _listKey.currentState?.removeItem(
                      i,
                      (context, animation) => SizeTransition(
                        sizeFactor: animation,
                        axisAlignment: 0.0,
                        child: CharacterCardWidget(character: removedItem),
                      ),
                      duration: const Duration(milliseconds: 300),
                    );
                    break;
                  }
                }
                for (var item in newList) {
                  if (!favorites.contains(item)) {
                    favorites.add(item);
                    _listKey.currentState?.insertItem(favorites.length - 1);
                  }
                }
                _sortFavorites();
              }
            },
            builder: (context, state) {
              if (state is FavoritesLoaded) {
                if (favorites.isEmpty) {
                  return SingleChildScrollView(
                    child: Center(
                      child: Column(
                        children: [
                          Lottie.asset(
                            'assets/json/morty_cry.json',
                            width: 300,
                            height: 300,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            S.of(context).no_characters,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 24,
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              backgroundColor: AppColors.darkColor,
                            ),
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  );
                }
                return AnimatedList(
                  key: _listKey,
                  initialItemCount: favorites.length,
                  itemBuilder: (context, index, animation) {
                    return SizeTransition(
                      sizeFactor: animation,
                      axisAlignment: 0.0,
                      child: CharacterCardWidget(character: favorites[index]),
                    );
                  },
                );
              }
              return const Center(child: CircularProgressIndicator());
            },
          ),
          Positioned(
            bottom: 16,
            right: 16,
            child: FloatingActionButton(
              shape: const CircleBorder(),
              onPressed: _showSortMenu,
              backgroundColor: AppColors.brightGreen,
              child: const Icon(Icons.sort, color: AppColors.darkColor),
            ),
          ),
        ],
      ),
    );
  }
}
