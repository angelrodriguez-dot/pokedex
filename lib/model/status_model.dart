class StatsModel {
  final String name;
  final String url;
  final int baseStat;

  StatsModel({required this.name, required this.url, required this.baseStat});

  factory StatsModel.fromJson(Map<String, dynamic> json) {
    Map<String,dynamic> stat = json["stat"];
    return StatsModel(name: stat["name"], url: stat["url"], baseStat: json["base_stat"]);
  }}