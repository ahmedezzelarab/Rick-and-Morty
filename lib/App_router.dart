import 'package:flutter/material.dart';
import 'package:learnapp1/business_logic/cubit/characters_cubit.dart';
import 'package:learnapp1/constants/string.dart';
import 'package:learnapp1/data/models/chracter.dart';
import 'package:learnapp1/data/repositry/characters_repo.dart';
import 'package:learnapp1/data/web_services/character_web_services.dart';
import 'package:learnapp1/presentation/screens/character_screen.dart';
import 'package:learnapp1/presentation/screens/characterdetails.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class AppRouter{
  late CharactersCubit charactersCubit;
  late CharactersRepo charactersRepo;
  AppRouter(){
    charactersRepo = CharactersRepo(CharacterWebServices());
    charactersCubit = CharactersCubit(charactersRepo);
    }

  Route? generateRoute(RouteSettings settings)
    {
      switch(settings.name){
        case characterscreen:
          return MaterialPageRoute(builder: (_) => BlocProvider(
            create: (context) => CharactersCubit(charactersRepo),
            child: CharacterScreen(),
          ));
       
      
      
        case characterdetailscreen:
        final character = settings.arguments as Character;

            return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (BuildContext context) =>
                CharactersCubit(charactersRepo),
            child: Characterdetails(
              character: character,
            ),
          ),
        );
       
    }
      return null;
    } 
}