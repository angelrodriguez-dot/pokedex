class AbilityModel {
  final String name;
  final String url;
  final int slot;

  AbilityModel({required this.name, required this.url, required this.slot});

  factory AbilityModel.fromJson(Map<String, dynamic> json) {
    Map<String,dynamic> stat = json["ability"];
    return AbilityModel(name: stat["name"], url: stat["url"], slot: json["slot"]);
  }}