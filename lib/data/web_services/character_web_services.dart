import 'package:learnapp1/constants/string.dart';
import 'package:dio/dio.dart';
class CharacterWebServices {
  late Dio dio;
  CharacterWebServices(){
    BaseOptions options = BaseOptions(
        baseUrl: baseUrl,
        receiveDataWhenStatusError: true
    );
    dio = Dio(options);
  }
  Future<List<Map<String, dynamic>>> getallcharacters() async {
    try {
      Response response = await dio.get('character');
      return List<Map<String, dynamic>>.from(
          response.data['results']
      );
    } catch (e) {
      print(e.toString());
      return [];
    }}
    Future<List<dynamic>> getCharacterQuotes(String charName) async {
    try {
      Response response = await dio.get('quote' , queryParameters: {'author' : charName});
      print(response.data.toString());
      return response.data;
    } catch (e) {
      print(e.toString());
      return [];
    }
  }
}