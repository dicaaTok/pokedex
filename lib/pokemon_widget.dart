import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'home_screen.dart';

class PokemonWidget extends StatelessWidget{
  final Color color;
  final String name;
  final String number;
  final String imageUrl;
  const PokemonWidget (
      {super.key, required this.color, required this.name, required this.number, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
   return
     Container(
     height: 112 * 2,
     width: 104 * 2,
     decoration: BoxDecoration(
       borderRadius: BorderRadius.circular(8*2),
       border: Border.all(color: color,
           width: 4),

     ),
     child: Column(
       crossAxisAlignment: CrossAxisAlignment.end,
       children: [
         SizedBox(height: 4,),
         Expanded(
           flex: 2,
           child: Text('#$number',style: TextStyle(fontSize: 8 * 2, color: color,),
           ),
         ),
         Expanded(
           flex: 5,
           child: Center(
               child:Image.network(imageUrl)
           ),
         ),
         Expanded(
           flex: 2,
           child: Container(
             width: MediaQuery.of(context).size.width,
             height: 24,
             color: Colors.green,
             child: Center(
               child: Text(
                 name,
                 style: TextStyle(fontSize: 10*2, color: Colors.white),
               ),
             ),
           ),
         ),
       ],
     ),
   );

  }
}