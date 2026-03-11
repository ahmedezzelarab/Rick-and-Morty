import 'package:flutter/material.dart';
import 'package:learnapp1/constants/mycolors.dart';
import 'package:learnapp1/constants/string.dart';
import 'package:learnapp1/data/models/chracter.dart';

class CharacterItem extends StatelessWidget {
 final Character character;
  CharacterItem({super.key, required this.character});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin:  EdgeInsetsDirectional.fromSTEB(8, 8, 8, 8),
      padding:  EdgeInsetsDirectional.all(4),
      decoration: BoxDecoration(
        color: Mycolors.myhite,
        borderRadius: BorderRadius.circular(8),
    ),
    child: InkWell(
      onTap: (){
        Navigator.pushNamed(context, characterdetailscreen, arguments: character);
      },
      child: GridTile(
      
        child: Hero(
          tag: character.id,
          child: Container(
            color: Mycolors.mygray,
            child: Image.network(character.image,width: double.infinity,height: double.infinity,
            fit: BoxFit.cover
            
            ,),
          ),
        ),
        footer: Container(
          padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
          width: double.infinity,
          color: Colors.black54,
          alignment: Alignment.bottomCenter,
          child: Text('${character.name}',
          style: TextStyle(
            fontSize: 16,
          height: 1.3,
          color: Mycolors.myhite,
          fontWeight: FontWeight.bold,
      
           ),
           overflow: TextOverflow.ellipsis,
           maxLines: 2,
           textAlign: TextAlign.center,
      ),)),
    ));
  }
}