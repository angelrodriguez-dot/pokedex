import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pokeapitest/config/colors.dart';
import 'package:pokeapitest/config/helpers.dart';
import 'package:pokeapitest/controller/pokedex_controller.dart';
import 'package:pokeapitest/model/ability_model.dart';
import 'package:pokeapitest/model/pokemon_model.dart';
import 'package:pokeapitest/view/widgets/data_divisor.dart';
import 'package:pokeapitest/view/widgets/pill.dart';
import 'package:provider/provider.dart';

import '../model/status_model.dart';

class PokemonDetailsPage extends StatelessWidget {
  PokemonDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    PokedexController watcherController = context.watch<PokedexController>();
    PokedexController readerController = context.read<PokedexController>();
    PokemonModel pokemon = watcherController.currentPokemon!;
    Color primary = PokemonTypeColors().getColor(pokemon.types.first.name);
    Color secondary = PokemonTypeColors().getColor(pokemon.types.last.name);
    ThemeData theme = Theme.of(context);
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        actionsPadding: EdgeInsetsGeometry.only(right: 12),
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(size: 40, color: IdentityColors.white),
        title: Text(
          pokemon.name,
          style: theme.textTheme.headlineLarge!.copyWith(
            color: IdentityColors.white,
          ),
        ),
        actions: [
          Text(
            pokemon.number,
            style: theme.textTheme.titleMedium!.copyWith(
              color: IdentityColors.white,
            ),
          ),
        ],
      ),
      backgroundColor: primary,
      body: Container(
        color: primary,
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: SvgPicture.asset(
                        "assets/images/pokeball.svg",
                        colorFilter: ColorFilter.mode(
                          IdentityColors.white.withOpacity(0.1),
                          BlendMode.srcIn,
                        ),
                        height: size.height * .3,
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Container(
                        width: size.width,
                        height: size.height *.65,
                        decoration: BoxDecoration(
                          color: IdentityColors.background,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0,vertical: 50),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: SizedBox(
                      height: size.height * .8,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        spacing: 15,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              !watcherController.isFirstPokemon
                                  ? IconButton(
                                      onPressed: () =>
                                          readerController.changePokemonPage(next: false),
                                      icon: SvgPicture.asset(
                                        "assets/images/chevron_left.svg",
                                        colorFilter: ColorFilter.mode(
                                          IdentityColors.white,
                                          BlendMode.srcIn,
                                        ),
                                        width: 24,
                                      ),
                                    )
                                  : SizedBox(width: 24),
                              Image.network(
                                pokemon.image,
                                width: size.width * .6,
                              ),
                              !watcherController.isLastPokemon
                                  ? IconButton(
                                      onPressed: () =>
                                          readerController.changePokemonPage(next: true),
                                      icon: SvgPicture.asset(
                                        "assets/images/chevron_right.svg",
                                        colorFilter: ColorFilter.mode(
                                          IdentityColors.white,
                                          BlendMode.srcIn,
                                        ),
                                        width: 24,
                                        matchTextDirection: true,
                                      ),
                                    )
                                  : SizedBox(width: 24),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 16,
                            children: [
                              PillWidget(
                                text: pokemon.types.first.name,
                                color: primary,
                              ),
                              if (pokemon.types.length > 1)
                                PillWidget(
                                  text: pokemon.types.elementAt(1).name,
                                  color: secondary,
                                ),
                            ],
                          ),
                          Text(
                            "About",
                            style: theme.textTheme.titleLarge!.copyWith(
                              color: primary,
                            ),
                          ),
                          IntrinsicHeight(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 30,
                              children: [
                                DataDivisor(
                                  topWidget: Row(
                                    children: [
                                      SvgPicture.asset(
                                        width: 16,
                                        "assets/images/weight.svg",
                                      ),
                                      Text(
                                        "${calculatePokemonWeight(hectograms: pokemon.weight)} kg",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                  botomLabel: "Weight",
                                ),
                                VerticalDivider(
                                  width: 20,
                                  color: IdentityColors.light,
                                  thickness: 1,
                                ),
                                DataDivisor(
                                  topWidget: Row(
                                    children: [
                                      SvgPicture.asset(
                                        width: 16,
                                        "assets/images/straighten.svg",
                                      ),
                                      Text(
                                        "${calculatePokemonHeight(decimetres: pokemon.height)} m",
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                  botomLabel: "Height",
                                ),
                                VerticalDivider(
                                  width: 20,
                                  color: IdentityColors.light,
                                  thickness: 1,
                                ),
                                DataDivisor(
                                  topWidget: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      for (AbilityModel ability
                                          in pokemon.abilities)
                                        Text(
                                          ability.name,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodySmall,
                                        ),
                                    ],
                                  ),
                                  botomLabel: "Moves",
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Center(
                              child: Text(
                                pokemon.description ?? "",
                                style: Theme.of(context).textTheme.bodySmall,
                                textAlign: TextAlign.justify,
                              ),
                            ),
                          ),
                          Center(
                            child: Text(
                              "Base Stats",
                              style: theme.textTheme.titleLarge!.copyWith(
                                color: primary,
                              ),
                            ),
                          ),
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    for (StatsModel stat in pokemon.stats)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 4,
                                        ),
                                        child: Text(
                                          getStatName(name: stat.name),
                                          style: theme.textTheme.titleSmall!
                                              .copyWith(color: primary),
                                        ),
                                      ),
                                  ],
                                ),
                                const VerticalDivider(width: 20, thickness: 1),
                                Expanded(
                                  child: Column(
                                    children: [
                                      for (StatsModel stat in pokemon.stats)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 4,
                                          ),
                                          child: Row(
                                            children: [
                                              SizedBox(
                                                width: 40,
                                                child: Text(
                                                  padNumber(
                                                    number: stat.baseStat,
                                                  ),
                                                  textAlign: TextAlign.right,
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: LinearProgressIndicator(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  value: stat.baseStat / 255,
                                                  color: primary,
                                                  backgroundColor: primary
                                                      .withOpacity(.1),
                                                  minHeight: 6,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
