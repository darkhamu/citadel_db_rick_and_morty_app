import 'package:hive/hive.dart';
import 'package:rick_and_morty/models/character_model.dart';

class FavoritesRepository {
  final Box<CharacterModel> _box = Hive.box<CharacterModel>('favorites');
  List<CharacterModel> getAll() => _box.values.toList();
  bool isFavorite(int id) => _box.containsKey(id);

  Future<void> add(CharacterModel character) async {
    await _box.put(character.id, character);
  }

  Future<void> remove(int id) async {
    await _box.delete(id);
  }
}
