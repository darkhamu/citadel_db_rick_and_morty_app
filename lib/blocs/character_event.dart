import 'package:equatable/equatable.dart';

sealed class CharactersEvent extends Equatable {
  const CharactersEvent();

  @override
  List<Object?> get props => [];
}

class LoadCharacters extends CharactersEvent {
  final int page;
  const LoadCharacters(this.page);

  @override
  List<Object?> get props => [page];
}

class RefreshCharacters extends CharactersEvent {}
