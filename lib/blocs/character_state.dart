import 'package:equatable/equatable.dart';
import 'package:rick_and_morty/models/character_model.dart';

sealed class CharactersState extends Equatable {
  const CharactersState();

  @override
  List<Object?> get props => [];
}

class CharactersInitial extends CharactersState {}

class CharactersLoading extends CharactersState {}

class CharactersLoaded extends CharactersState {
  final List<CharacterModel> characters;
  final bool hasMore;
  const CharactersLoaded(this.characters, {this.hasMore = true});

  @override
  List<Object?> get props => [characters, hasMore];
}

class CharactersError extends CharactersState {
  final String message;
  const CharactersError(this.message);

  @override
  List<Object?> get props => [message];
}
