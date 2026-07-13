import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pokeapitest/config/colors.dart';
import 'package:pokeapitest/view/widgets/sort_modal.dart';

class FilterButton extends StatefulWidget {
  const FilterButton({super.key});

  @override
  State<FilterButton> createState() => _FilterButtonState();
}

class _FilterButtonState extends State<FilterButton> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: theme.scaffoldBackgroundColor,
      ),
      alignment: Alignment.center,
      child: IconButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0,vertical: 110),
                  child: Material(
                    borderRadius: BorderRadius.circular(23),
                    color: IdentityColors.primaryColor,
                    child: IntrinsicWidth(
                      child: SortModal(),
                    ),
                  ),
                ),
              );
            },
          );
        },
        icon: SvgPicture.asset(
          "assets/images/tag.svg",
          colorFilter: ColorFilter.mode(theme.primaryColor, BlendMode.srcIn),
        ),
      ),
    );
  }
}
