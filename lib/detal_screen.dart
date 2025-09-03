import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pokedex/pokedex_model.dart';

class DetalScreen extends StatelessWidget{
  final PokedexModel model;

  const DetalScreen({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: model.color,
      body: SafeArea(
        child: Stack(
             children: [
               Positioned(
                 right: 1,
                 top: 1 ,
                 child: Icon(
                   Icons.catching_pokemon,
                   size: 308,
                   color: Colors.white.withValues(alpha: 0.2),
                 ),
               ),
               Align(
                 alignment: Alignment.bottomCenter,
                 child: Container(
                   margin: EdgeInsets.all(4),
                     decoration: BoxDecoration(
                   color: Colors.white,
                   borderRadius: BorderRadius.circular(8),
                 ),
                   width: MediaQuery.of(context).size.width,
                   height: MediaQuery.of(context).size.width * 0.5,
               ),
               ),
               Positioned(
                 right: 1,
                 left: 1,
                 top: 1,
                 child: Container(
                   margin: EdgeInsets.only(top: 80),

                   height: 200,
                 ),
               ),
               Image.network(model.imageUrl),



             ],
        ),
      ),

    );
  }
}