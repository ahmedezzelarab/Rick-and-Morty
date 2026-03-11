import 'package:learnapp1/business_logic/cubit/characters_states.dart';
import 'package:learnapp1/data/models/chracter.dart';
import 'package:learnapp1/data/repositry/characters_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CharactersCubit extends Cubit<CharactersState>{
  late CharactersRepo characterRepository;
  
  List<Character> characters=[];
  CharactersCubit(this.characterRepository) : super(CharactersInitial());
  List<Character> getallcharacters() {
    characterRepository.getallcharacters().then((characters){
      emit(CharactersLoading(characters));
      this.characters = characters;
    });
    return characters;
  }
  void getQuotes(String charName) {
    characterRepository.getCharacterQuotes(charName).then((quotes) {
      emit(QuotesLoaded(quotes));
    });
  }
}