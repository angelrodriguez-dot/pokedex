import 'package:flutter/material.dart';
import 'package:pokeapitest/config/colors.dart';
import 'package:provider/provider.dart';
import 'package:pokeapitest/controller/pokedex_controller.dart';

class SortModal extends StatefulWidget {
  const SortModal({super.key});

  @override
  State<SortModal> createState() => _SortModalState();
}

class _SortModalState extends State<SortModal> {
  late SortOption _selectedOption;

  @override
  void initState() {
    super.initState();
    final controller = context.read<PokedexController>();
    _selectedOption = controller.currentSort;
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(25)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Text("Sort by:", style: theme.textTheme.titleMedium!.copyWith(color: IdentityColors.white)),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: IdentityColors.background,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Column(
                children: [
                  RadioListTile<SortOption>(
                    value: SortOption.number,
                    groupValue: _selectedOption,
                    visualDensity: VisualDensity.compact,
                    contentPadding: EdgeInsetsGeometry.all(0),
                    title: Text("Number", style: theme.textTheme.bodySmall),
                    onChanged: (value) {
                      context.read<PokedexController>().changeSortOption(value!);
                      Navigator.pop(context);
                    },
                  ),
                  RadioListTile<SortOption>(
                    value: SortOption.name,
                    groupValue: _selectedOption,
                    visualDensity: VisualDensity.compact,
                    contentPadding: EdgeInsetsGeometry.all(0),
                    title: Text("Name", style: theme.textTheme.bodySmall),
                    onChanged: (value) {
                      context.read<PokedexController>().changeSortOption(value!);
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
