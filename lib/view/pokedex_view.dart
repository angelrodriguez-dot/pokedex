import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:pokeapitest/config/colors.dart';
import 'package:pokeapitest/controller/pokedex_controller.dart';
import 'package:pokeapitest/view/widgets/filter.dart';
import 'package:pokeapitest/view/widgets/pokemon_card.dart';
import 'package:provider/provider.dart';

class PokedexPage extends StatefulWidget {
  const PokedexPage({super.key});

  @override
  State<PokedexPage> createState() => _PokedexPageState();
}

class _PokedexPageState extends State<PokedexPage> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late PokedexController pokedexReader;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      pokedexReader.loadPokedex(context: context);
    });
    pokedexReader = context.read<PokedexController>();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        pokedexReader.loadPokedex(context: context ,loadMore: true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    PokedexController pokedexController = context.watch<PokedexController>();
    ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 20,
          children: [
            SvgPicture.asset(
              'assets/images/pokeball.svg',
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                IdentityColors.white,
                BlendMode.srcIn,
              ),
            ),
            Text('Pokédex'),
          ],
        ),
      ),
      body: Container(
        color: theme.primaryColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsetsGeometry.all(10),
              child: Row(
                spacing: 20,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Flexible(
                    child: SearchBar(
                      hintText: "Search",
                      padding: WidgetStatePropertyAll<EdgeInsetsGeometry>(
                        EdgeInsetsGeometry.symmetric(
                          horizontal: 10,
                          vertical: 0,
                        ),
                      ),
                      leading: SvgPicture.asset(
                        "assets/images/search.svg",
                        width: 16,
                        height: 16,
                        colorFilter: ColorFilter.mode(
                          theme.primaryColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      trailing: [
                        if (_searchController.text.isNotEmpty)
                          IconButton(
                            onPressed: () => setState(() {
                              _searchController.clear();
                              pokedexReader.filterList = [];
                            }),
                            icon: SvgPicture.asset(
                              "assets/images/close.svg",
                              width: 16,
                              height: 16,
                              colorFilter: ColorFilter.mode(
                                theme.primaryColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                      ],
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() => pokedexReader.searchPokemon(value));
                      },
                    ),
                  ),
                  FilterButton(),
                ],
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.only(
                      top: 10,
                      left: 10,
                      right: 10,
                      bottom: 5,
                    ),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          24,
                        ), // ajusta manualmente
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 25.0,
                        ),
                        child: GridView.builder(
                          controller: _scrollController,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                              ),
                          itemCount: pokedexController.pokemonList.length,
                          itemBuilder: (context, index) => PokemonCard(
                            pokemon: context
                                .read<PokedexController>()
                                .getPokemon(number: index),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (pokedexController.isLoading)
                    Container(
                      color: theme.shadowColor.withOpacity(0.4),
                      child: Center(
                        child: LoadingAnimationWidget.inkDrop(
                          color: theme.primaryColor,
                          size: 100,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
