import 'package:learnapp1/data/models/Quots.dart';
import 'package:learnapp1/data/models/chracter.dart';
import 'package:learnapp1/data/web_services/character_web_services.dart';

class CharactersRepo {
  final CharacterWebServices characterWebServices;
  CharactersRepo(this.characterWebServices);
  Future<List<Character>> getallcharacters() async {
    final characters = await characterWebServices.getallcharacters();
    return characters.map((character) => Character.fromJson(character)).toList();

  
    
}
Future<List<Quote>> getCharacterQuotes(String charName) async {
    final quotes = await characterWebServices.getCharacterQuotes(charName);
    return quotes.map((charQuotes) => Quote.fromJson(charQuotes)).toList();
  }}