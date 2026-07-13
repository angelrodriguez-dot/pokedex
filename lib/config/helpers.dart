String capitalizeFirstLetter(String text) {
  if (text.isEmpty) return text;
  return text[0].toUpperCase() + text.substring(1);
}

double calculatePokemonHeight({required int decimetres}) {
  return decimetres / 10;
}

double calculatePokemonWeight({required int hectograms}) {
  return hectograms / 10;
}

String padNumber({required int number}) {
  return number.toString().padLeft(3, "0");
}

String getStatName({required String name}) {
  switch (name) {
    case "hp":
      return "HP";
    case "attack":
      return "ATK";
    case "defense":
      return "DEF";
    case "special-attack":
      return "SATK";
    case "special-defense":
      return "SDEF";
    case "speed":
      return "SPD";
    default:
      return "";
  }
}
