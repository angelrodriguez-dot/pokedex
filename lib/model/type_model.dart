import 'package:pokeapitest/config/helpers.dart';

class TypeModel {
  final String name;
  final String url;
  final int slot;

  TypeModel({required this.name, required this.url, required this.slot});

  factory TypeModel.fromJson(Map<String, dynamic> json) {
    Map<String,dynamic> type = json["type"];
    return TypeModel(name: capitalizeFirstLetter(type["name"]), url: type["url"], slot: json["slot"]);
  }
}
