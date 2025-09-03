
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pokedex/pokedex_model.dart';
import 'package:pokedex/pokemon_widget.dart';

final bulbaUrl = 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.pngwing.com%2Fru%2Ffree-png-vcnqb&psig=AOvVaw3Hdu_f7MzIVrnWglmGhE-P&ust=1756913770047000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCKC76f2zuo8DFQAAAAAdAAAAABAE';
final chamanUrl = 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.joom.ru%2Fru%2Fproducts%2F60bf1dcae0e4ba01704d8821&psig=AOvVaw1RKOpna6kxgfrV8UibhGEB&ust=1756966625674000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCNj9r_b4u48DFQAAAAAdAAAAABAE';
final squirtleUrl = 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.pngwing.com%2Fen%2Fsearch%3Fq%3DSquirtle&psig=AOvVaw2DmY6mZFHcafxe7gx8Q-3k&ust=1756972075284000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCMiUqbyNvI8DFQAAAAAdAAAAABAE';
final butterfreeUrl = 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.pokemon.com%2Fus%2Fpokedex%2Fbutterfree&psig=AOvVaw3tcdtkWzkd2BL28j4hAfiR&ust=1756972441049000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCOj788KOvI8DFQAAAAAdAAAAABAE';
final pikachuUrl = 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.pngfind.com%2Fmpng%2FibTomho_pikachu-vector-by-elfaceitoso-pokemon-pikachu-hd-png%2F&psig=AOvVaw27Cj3Xxre-yd2wsxNFtkWo&ust=1756972543449000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCJi4mPSOvI8DFQAAAAAdAAAAABAE';
final gastlyUrl = 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.pngfind.com%2Fmpng%2FihhihTo_gastly-pokemon-hd-png-download%2F&psig=AOvVaw03I2qLjtAV7i42pfkOR-f4&ust=1756972645641000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCJDT7KSPvI8DFQAAAAAdAAAAABAE';
final dittooUrl = 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.vhv.rs%2Fviewpic%2FThxRiTR_132ditto-ditto-pokemon-hd-png-download%2F&psig=AOvVaw2H5zDfXELpzh8JY3EGZJMo&ust=1756972730468000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCIip8syPvI8DFQAAAAAdAAAAABAE';
final mewUrl = 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fwww.pngfind.com%2Fmpng%2Fxiihii_file-151mew-pokemon-mew-png-transparent-png%2F&psig=AOvVaw3w8u5YN6b8cLKLceU0duix&ust=1756972779078000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCMCXjuSPvI8DFQAAAAAdAAAAABAE';
final aronUrl = 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fbulbapedia.bulbagarden.net%2Fwiki%2FAron_%2528Pok%25C3%25A9mon%2529&psig=AOvVaw3jw1IPb5JDCQ_2kGReB3TX&ust=1756972820778000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCOjN-_mPvI8DFQAAAAAdAAAAABAI';


class HomeScreen extends StatefulWidget {
  const HomeScreen ({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final listPokemon = [
    PokedexModel(name: 'Bulbazavr', number: '001', imageUrl: bulbaUrl, color: Colors.greenAccent),
    PokedexModel(name: 'Charmonder', number: '004', imageUrl: chamanUrl, color: Colors.orange),
    PokedexModel(name: 'Squirtle', number: '007', imageUrl: squirtleUrl, color: Colors.blue),
    PokedexModel(name: 'Butterfree', number: '012', imageUrl: butterfreeUrl, color: Colors.green),
    PokedexModel(name: 'Pikachu', number: '025', imageUrl: pikachuUrl, color: Colors.yellowAccent),
    PokedexModel(name: 'Gastly', number: '092', imageUrl: gastlyUrl, color: Colors.purple),
    PokedexModel(name: 'Вittoo', number: '132', imageUrl: dittooUrl, color: Colors.blueGrey),
    PokedexModel(name: 'Mew', number: '152', imageUrl: mewUrl, color: Colors.purpleAccent),
    PokedexModel(name: 'Aron', number: '304', imageUrl: aronUrl, color: Colors.white70),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 24,
              ),
              child: Row(
                children: [Icon(Icons.catching_pokemon,
                    size: 32,
                ),
                  Text('Pokedex',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  ),
                  Spacer(),
                  Icon(Icons.arrow_downward)
                ],

              ),
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                ),
                itemBuilder: (_, index) {
                  final pokemon = listPokemon[index];
                  return InkWell(
                    onTap: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => DetalScreen(
                                  model: pokemon
                              ),
                          ),
                      );
                    },
                    child: PokemonWidget(
                      color: pokemon.color,
                      name: pokemon.name,
                      number: pokemon.number,
                      imageUrl: pokemon.imageUrl,
                                    ),
                  );
              },

                itemCount: listPokemon.length,
            ),
            ),
          ],
                ),
        )
      )
    );
  }
}