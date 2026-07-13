import 'package:flutter/material.dart';
import 'package:pokeapitest/config/colors.dart';

class DataDivisor extends StatelessWidget {
  final Widget topWidget;
  final String botomLabel;

  const DataDivisor({
    super.key,
    required this.topWidget,
    required this.botomLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(flex: 3, child: Center(child: topWidget)),
        Expanded(
          flex: 1,
          child: Text(
            botomLabel,
            style: Theme.of(
              context,
            ).textTheme.labelSmall!.copyWith(color: IdentityColors.medium),
          ),
        ),
      ],
    );
  }
}
