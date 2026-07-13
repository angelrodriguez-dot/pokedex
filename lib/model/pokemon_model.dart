import 'package:pokeapitest/model/ability_model.dart';
import 'package:pokeapitest/model/status_model.dart';
import 'package:pokeapitest/model/type_model.dart';

import '../config/helpers.dart';

class PokemonModel {
  final int id;
  final String number;
  final String name;
  final String image;
  final List<TypeModel> types;
  final int weight;
  final int height;
  final List<AbilityModel> abilities;
  String? description;
  final List<StatsModel> stats;

  PokemonModel({
    required this.id,
    required this.name,
    required this.image,
    required this.types,
    required this.stats,
    required this.weight,
    required this.height,
    required this.abilities,
    required this.number,
  });

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    List<TypeModel> typeList = (json["types"] as List)
        .map((type) => TypeModel.fromJson(type))
        .toList();
    List<StatsModel> statList = (json["stats"] as List)
        .map((stats) => StatsModel.fromJson(stats))
        .toList();
    List<AbilityModel> abilityList = (json["abilities"] as List)
        .map((ability) => AbilityModel.fromJson(ability))
        .toList();

    return PokemonModel(
      id: json["id"],
      number:"#${json["id"].toString().padLeft(3, "0")}",
      name: capitalizeFirstLetter(json["name"]),
      image:
          json["sprites"]["other"]["official-artwork"]["front_default"] ?? "",
      types: typeList,
      stats: statList,
      weight: json["weight"],
      height: json["height"],
      abilities: abilityList,
    );
  }
}
