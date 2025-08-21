import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty/models/character_model.dart';
import 'package:rick_and_morty/repositories/favorites_repository.dart';

abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object?> get props => [];
}

class LoadFavorites extends FavoritesEvent {}

class ToggleFavorite extends FavoritesEvent {
  final CharacterModel character;
  const ToggleFavorite(this.character);

  @override
  List<Object?> get props => [character];
}

abstract class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object?> get props => [];
}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<CharacterModel> favorites;
  const FavoritesLoaded(this.favorites);

  @override
  List<Object?> get props => [favorites];
}

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final FavoritesRepository repo;

  FavoritesBloc(this.repo) : super(FavoritesInitial()) {
    on<LoadFavorites>((event, emit) {
      emit(FavoritesLoaded(repo.getAll()));
    });

    on<ToggleFavorite>((event, emit) async {
      if (repo.isFavorite(event.character.id)) {
        await repo.remove(event.character.id);
      } else
        await repo.add(event.character);
      emit(FavoritesLoaded(repo.getAll()));
    });
  }
}
