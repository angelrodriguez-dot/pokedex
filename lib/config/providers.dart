import 'package:pokeapitest/controller/pokedex_controller.dart';
import 'package:provider/provider.dart';

List getProviderList = [
  ChangeNotifierProvider<PokedexController>(create: (_) => PokedexController())
];