import 'package:flutter/material.dart';
import 'package:pokeapitest/config/colors.dart';

class PillWidget extends StatelessWidget {
  final String text;
  final Color color;

  const PillWidget({
    super.key,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall!.copyWith(color: IdentityColors.white),
      ),
    );
  }
}
