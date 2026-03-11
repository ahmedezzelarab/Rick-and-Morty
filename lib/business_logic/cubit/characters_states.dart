import 'package:learnapp1/data/models/Quots.dart';
import 'package:learnapp1/data/models/chracter.dart';

abstract class CharactersState {
  

}
class CharactersInitial extends CharactersState {}
class CharactersLoading extends CharactersState {
  final List<Character> characters ;
  CharactersLoading(this.characters);
}
class QuotesLoaded extends CharactersState {
  final List<Quote> quotes;

  QuotesLoaded(this.quotes);
}