import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:rick_and_morty/blocs/character_event.dart';
import 'package:rick_and_morty/blocs/character_state.dart';
import 'package:rick_and_morty/models/character_model.dart';
import 'package:rick_and_morty/services/api_service.dart';

class CharactersBloc extends Bloc<CharactersEvent, CharactersState> {
  final ApiService api;
  final Box<CharacterModel> cacheBox = Hive.box<CharacterModel>('characters');
  CharactersBloc(this.api) : super(CharactersInitial()) {
    on<LoadCharacters>(_onLoadCharacters);
    on<RefreshCharacters>(_onRefreshCharacters);
  }

  int _page = 1;
  bool _hasMore = true;
  final List<CharacterModel> _items = [];

  Future<void> _onLoadCharacters(
    LoadCharacters event,
    Emitter<CharactersState> emit,
  ) async {
    if (!_hasMore && event.page > 1) return;
    if (_items.isEmpty) {
      if (cacheBox.isNotEmpty) {
        emit(CharactersLoaded(cacheBox.values.toList(), hasMore: false));
      } else {
        emit(CharactersLoading());
      }
    }

    try {
      final res = await api.getCharacters(event.page, null);
      if (event.page == 1) {
        _items.clear();
        cacheBox.clear();
      }
      _items.addAll(res.items);

      for (var c in res.items) {
        cacheBox.put(c.id, c);
      }

      _page = event.page + 1;
      _hasMore = res.hasMore;
      emit(CharactersLoaded(List.of(_items), hasMore: _hasMore));
    } catch (e) {
      if (cacheBox.isNotEmpty) {
        emit(CharactersLoaded(cacheBox.values.toList(), hasMore: false));
      } else {
        emit(CharactersError(e.toString()));
      }
    }
  }

  Future<void> _onRefreshCharacters(
    RefreshCharacters event,
    Emitter<CharactersState> emit,
  ) async {
    _page = 1;
    _hasMore = true;
    _items.clear();
    add(LoadCharacters(_page));
  }

  void loadNextPage() {
    if (_hasMore) add(LoadCharacters(_page));
  }
}
