import 'dart:math';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:learnapp1/business_logic/cubit/characters_cubit.dart';
import 'package:learnapp1/business_logic/cubit/characters_states.dart';
import 'package:learnapp1/constants/mycolors.dart';
import 'package:learnapp1/data/models/chracter.dart';

class Characterdetails extends StatelessWidget {
  Characterdetails({super.key, required this.character});
  final Character character;
  @override
  Widget buildsliverappbar() {
    return SliverAppBar(
        expandedHeight: 600,
        pinned: true,
        centerTitle: true,
        flexibleSpace: FlexibleSpaceBar(
          title: Text(
            character.name,
            style: TextStyle(
              color: Mycolors.myhite,
            ),
          ),
          background: Hero(
            tag: character.id,
            child: Image.network(character.image, fit: BoxFit.cover),
          ),
        ));
  }
Widget characterInfo(String title, String value) {
    return RichText(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        children: [
          TextSpan(
            text: title,
            style: TextStyle(
              color: Mycolors.myhite,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          TextSpan(
            text: value,
            style: TextStyle(
              color: Mycolors.myhite,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
 Widget checkIfQuotesAreLoaded(CharactersState state) {
    if (state is QuotesLoaded) {
      return displayRandomQuoteOrEmptySpace(state);
    } else {
      return showProgressIndicator();
    }
  }
  Widget displayRandomQuoteOrEmptySpace(state) {
    var quotes = (state).quotes;
    if (quotes.length != 0) {
      int randomQuoteIndex = Random().nextInt(quotes.length - 1);
      return Center(
        child: DefaultTextStyle(
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            color: Mycolors.myhite,
            shadows: [
              Shadow(
                blurRadius: 7,
                color: Mycolors.myyelloew,
                offset: Offset(0, 0),
              )
            ],
          ),
          child: AnimatedTextKit(
            repeatForever: true,
            animatedTexts: [
              FlickerAnimatedText(quotes[randomQuoteIndex].quote),
            ],
          ),
        ),
      );
    } else {
      return Container();
    }
  }

  Widget showProgressIndicator() {
    return Center(
      child: CircularProgressIndicator(
        color: Mycolors.myyelloew,
      ),
    );
  }
  Widget buildDivider(double endIndent) {
    return Divider(
      height: 30,
      endIndent: endIndent,
      color: Mycolors.myyelloew,
      thickness: 2,
    );
  }
  @override
  Widget build(BuildContext context) {
     BlocProvider.of<CharactersCubit>(context).getQuotes(character.name);
    return Scaffold(
      backgroundColor: Mycolors.mygray,
      body: CustomScrollView(
        slivers: [
          buildsliverappbar(),
          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                padding: EdgeInsets.all(8),
                margin: EdgeInsets.fromLTRB(14, 14, 14, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                      
                      characterInfo(
                          'Gender : ', character.gender),
                      buildDivider(250),
                      characterInfo('Seasons : ',
                          character.episodes.join(' / ')),
                      buildDivider(280),
                      characterInfo('Status : ', character.status),
                      buildDivider(300),
                      
                      characterInfo('Actor/Actress : ', character.name),
                      buildDivider(235),
                      SizedBox(
                        height: 20,
                      ),
                      BlocBuilder<CharactersCubit, CharactersState>(
                        builder: (context, state) {
                          return checkIfQuotesAreLoaded(state);
                        },
                      ),
                    ],
                    
                ),
              ),
              SizedBox(
                  height: 500,
                )
            ]),
            
          ),/**/
        ],
      ),
    );
  }
}
