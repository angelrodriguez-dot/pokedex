import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pokeapitest/controller/pokedex_controller.dart';
import 'package:pokeapitest/model/pokemon_model.dart';
import 'package:pokeapitest/view/pokemon_details.view.dart';
import 'package:provider/provider.dart';

class PokemonCard extends StatelessWidget {
  PokemonModel pokemon;

  PokemonCard({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return GestureDetector(
      onTap: () async{
        await context.read<PokedexController>().setCurrentPokemon(pokemon: pokemon);
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => PokemonDetailsPage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return ScaleTransition(scale: animation, child: child);
                },
          ),
        );
      },
      child: Container(
        height: 108,
        width: 104,
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(7.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 3,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: double.infinity,
                height: 44,
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(7.0),
                    bottomRight: Radius.circular(7.0),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Align(
                    alignment: AlignmentGeometry.topRight,
                    child: Text(
                      pokemon.number,
                      style: theme.textTheme.labelSmall,
                    ),
                  ),
                  Image.network(
                    pokemon.image,
                    width: 72,
                    height: 72,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null)
                        return child;
                      else {
                        return Center(
                          child: SvgPicture.asset(
                            "assets/images/pokeball.svg",
                            width: 72,
                            height: 72,
                          ),
                        );
                      }
                    },
                  ),
                  Text(pokemon.name, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
