import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:pokeapitest/model/pokemon_model.dart';

class PokedexService {
  final Dio _dio = Dio(BaseOptions(baseUrl: dotenv.get("POKE_URL")));

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Error"),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cerrar"),
            ),
          ],
        );
      },
    );
  }

  Future<List<Map<String, dynamic>>> fetchPokemonList({
    required BuildContext context,
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final response = await _dio.get(
        "/pokemon",
        queryParameters: {"limit": limit, "offset": offset},
      );

      final results = response.data["results"] as List;
      return results
          .map((item) => {"name": item["name"], "url": item["url"]})
          .toList();
    } on DioException catch (e) {
      _showErrorDialog(context, "Error al obtener lista: ${e.message}");
      return [];
    } catch (e) {
      _showErrorDialog(context, "Error inesperado: $e");
      return [];
    }
  }

  Future<PokemonModel?> fetchPokemonDetail(
    BuildContext context,
    String search,
  ) async {
    try {
      final response = await _dio.get("/pokemon/$search");
      return PokemonModel.fromJson(response.data);
    } on DioException catch (e) {
      return null;
    } catch (e) {
      _showErrorDialog(context, "Error inesperado: $e");
      return null;
    }
  }

  Future<String> fetchPokemonDescription({
    required BuildContext context,
    required int number,
  }) async {
    try {
      final response = await _dio.get("/characteristic/$number");

      final results = (response.data["descriptions"] as List).firstWhere(
        (element) => element["language"]["name"] == "es",
      );
      return results["description"];
    } on DioException catch (e) {
      _showErrorDialog(
        context,
        "Error al obtener la descripción: ${e.message}",
      );
      return "no se pudo obtener la descripción";
    } catch (e) {
      _showErrorDialog(context, "Error inesperado: $e");
      return "sin descripción";
    }
  }

  Future<List<PokemonModel>?> searchPokemon(
    BuildContext context,
    String term,
  ) async {
    final pokemon = await fetchPokemonDetail(context, term);
    return pokemon != null ? [pokemon] : null;
  }

  Future<List<PokemonModel>> buildPokedex({
    required BuildContext context,
    int limit = 20,
    int offset = 0,
  }) async {
    final list = await fetchPokemonList(
      context: context,
      limit: limit,
      offset: offset,
    );

    try {
      final futures = list
          .map((item) => fetchPokemonDetail(context, item["name"]!))
          .toList();
      final results = await Future.wait(futures);

      return results.whereType<PokemonModel>().toList();
    } catch (e) {
      _showErrorDialog(context, "Error al construir Pokédex");
      return [];
    }
  }
}
