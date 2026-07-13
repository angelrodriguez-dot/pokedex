import 'package:flutter/material.dart';
import 'package:pokeapitest/data/pokedex_service.dart';
import 'package:pokeapitest/model/pokemon_model.dart';

enum SortOption { number, name }

class PokedexController with ChangeNotifier {
  final PokedexService _service = PokedexService();
  List<PokemonModel> fullpokemonList = [];
  List<PokemonModel>? filterList = [];
  bool isLoading = false;
  int offset = 0;
  final int limit = 20;
  SortOption currentSort = SortOption.number;
  BuildContext? _context;

  List<PokemonModel> get pokemonList => filterList == null ? [] :
      filterList!.isEmpty ? fullpokemonList : filterList!;

  PokemonModel? currentPokemon;

  bool get isFirstPokemon => pokemonList.first == currentPokemon;

  bool get isLastPokemon => pokemonList.last == currentPokemon;

  Future<void> loadPokedex({
    required BuildContext context,
    bool loadMore = false,
  }) async {
    if (isLoading) return;
    isLoading = true;
    notifyListeners();
    _context = context;

    final newPokemons = await _service.buildPokedex(
      context: context,
      limit: limit,
      offset: offset,
    );
    fullpokemonList.addAll(newPokemons);

    offset += limit;
    changeSortOption(currentSort);
    isLoading = false;
    notifyListeners();
  }

  sortByNumber() {
    pokemonList.sort((a, b) => a.id.compareTo(b.id));
    notifyListeners();
  }

  sortByName() {
    pokemonList.sort((a, b) => a.name.compareTo(b.name));
    notifyListeners();
  }

  changeSortOption(SortOption option) {
    currentSort = option;
    if (option == SortOption.number) {
      sortByNumber();
    } else {
      sortByName();
    }
  }

  setDescription() async {
    if (currentPokemon!.description != null) return;
    String description = await _service.fetchPokemonDescription(
      context: _context!,
      number: currentPokemon!.id,
    );

    pokemonList
            .firstWhere((element) => element == currentPokemon!)
            .description =
        description;

    notifyListeners();
  }

  setCurrentPokemon({required PokemonModel pokemon}) {
    currentPokemon = pokemon;
    setDescription();

    notifyListeners();
  }

  changePokemonPage({required bool next}) {
    next ? nextPokemon() : previousPokemon();
    setDescription();
  }

  previousPokemon() {
    int index = pokemonList.indexOf(currentPokemon!);
    setCurrentPokemon(pokemon: pokemonList[index - 1]);

    notifyListeners();
  }

  nextPokemon() {
    int index = pokemonList.indexOf(currentPokemon!);
    setCurrentPokemon(pokemon: pokemonList[index + 1]);

    notifyListeners();
  }

  Future<void> searchPokemon(String term) async {
    filterList = fullpokemonList.where((pokemon) {
      final termLower = term.toLowerCase();
      final matchesName = pokemon.name.toLowerCase().contains(termLower);
      final matchesId = pokemon.id.toString().contains(termLower);
      return matchesName || matchesId;
    }).toList();

    if (filterList!.isEmpty) {
      filterList = (await _service.searchPokemon(_context!, term));
    }

    notifyListeners();
  }

  PokemonModel getPokemon({required int number}) {
    return pokemonList[number];
  }
}
