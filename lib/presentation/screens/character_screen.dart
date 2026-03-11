import 'dart:ffi';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter/material.dart';
import 'package:flutter_offline/flutter_offline.dart';
import 'package:learnapp1/business_logic/cubit/characters_cubit.dart';
import 'package:learnapp1/business_logic/cubit/characters_states.dart';
import 'package:learnapp1/constants/mycolors.dart';
import 'package:learnapp1/data/models/chracter.dart';
import 'package:learnapp1/presentation/widgets/character_item.dart';

class CharacterScreen extends StatefulWidget {
  const CharacterScreen({super.key});

  @override
  State<CharacterScreen> createState() => _CharacterScreenState();
}

class _CharacterScreenState extends State<CharacterScreen> {
  late List<Character> characters;
  late List<Character> searchforcharacters;
  bool _issearch = false ;
  final _searchtextcontroller = TextEditingController();
 Widget _buildsearchfield(){
    return TextField(
      controller: _searchtextcontroller,
      cursorColor: Mycolors.myyelloew,
      decoration: InputDecoration(
        hintText: 'Find aa character',
        border: InputBorder.none,
        hintStyle: TextStyle(color: Mycolors.mygray,fontSize: 18)
      ),
      style: TextStyle(color: Mycolors.mygray,fontSize: 18),
      onChanged: (searchedcharacter){
        addsearchedforitemsTosearchedlist(searchedcharacter);
      },
    );
 }   
void addsearchedforitemsTosearchedlist(String searchedcharacter) {

  searchforcharacters = characters.where((character) =>
   character.name.toLowerCase().startsWith(searchedcharacter)
   ).toList();
   setState(() {
     
   });
}
void _clearsearch(){
  setState(() {
    _searchtextcontroller.clear();
  });
}
   List<Widget> buildappbaractions(){
    if(_issearch){
      return [
        IconButton(onPressed: (){
          _clearsearch();
          Navigator.pop(context);
        },icon: Icon(Icons.close,color: Mycolors.mygray,))];}
        else{
          return [
            IconButton(onPressed: _startsearch, icon: Icon(Icons.search,color: Mycolors.mygray,))];
        }
    }
void _startsearch(){ModalRoute.of(context)!.addLocalHistoryEntry(LocalHistoryEntry(onRemove: _stopsearch));
setState(() {
  _issearch=true;
});}
void _stopsearch(){
  _clearsearch();
  setState(() {
  _issearch=false;
  });}

  @override
  void initState() {
    super.initState();
  characters = BlocProvider.of<CharactersCubit>(context).getallcharacters();
      }
     
  Widget buildblocwidget() {
    return BlocBuilder<CharactersCubit,CharactersState>(builder: (context,state){
      if(state is CharactersLoading){
        characters= state.characters;

        return buildloadinglistview();
      }
      return CircularProgressIndicator();
    });
  }

  Widget buildloadinglistview() {
    return SingleChildScrollView(
      child: Container(
        color: Mycolors.mygray,
        child: Column(
          children: [
            buildcharacterlist()
          ],
        )
      )
          
    );
  }
    Widget buildcharacterlist() {
      return GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
      childAspectRatio: 2/3,
      mainAxisSpacing: 1,
      crossAxisSpacing: 1),shrinkWrap: true,physics: ClampingScrollPhysics(),
      padding:  EdgeInsets.zero,itemCount:_searchtextcontroller.text.isEmpty ? characters.length : searchforcharacters.length, itemBuilder: (context,index){
        return CharacterItem(character: _searchtextcontroller.text.isEmpty ? characters[index] : searchforcharacters[index],);
      });
    }
    Widget _buildAppBarTitle(){
      return Text('Characters',style: TextStyle(color: Mycolors.mygray),);
    }
    Widget showLoadingIndicator() {
    return Center(
      child: CircularProgressIndicator(
        color: Mycolors.myyelloew,
      ),
    );
  }
    Widget buildNoInternetWidget() {
    return Center(
      child: Container(
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 20,
            ),
            Text(
              'Can\'t connect .. check internet',
              style: TextStyle(
                fontSize: 22,
                color: Mycolors.mygray,
              ),
            ),
            Image.asset('assets/images/no_internet.png')
          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Mycolors.myyelloew,
        leading: _issearch ? BackButton(color: Mycolors.mygray,):Container(),
        title: _issearch ? _buildsearchfield() : _buildAppBarTitle(),
        actions: buildappbaractions(),
      ),
     body  : OfflineBuilder(
        connectivityBuilder: (
          BuildContext context,
          List<ConnectivityResult> connectivity,
          Widget child,
        ) {
          final bool connected = !connectivity.contains(ConnectivityResult.none);

          if (connected) {
            return buildblocwidget();
          } else {
            return buildNoInternetWidget();
          }
        },
        child: showLoadingIndicator(),
      ),
    
    );
  }
}