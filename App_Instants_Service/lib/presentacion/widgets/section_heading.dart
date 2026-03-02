import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

class SectionHeading extends StatelessWidget {
  SectionHeading({
    required this.title1,
    this.title1TextStyle,
    this.title2TextStyle,
    this.hasTitle2 = true,
  });

  final String title1;

  final TextStyle? title1TextStyle;
  final TextStyle? title2TextStyle;
  final bool? hasTitle2;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title1,
          style: title1TextStyle ??
              theme.textTheme.titleSmall!
                  .copyWith(color: reserveColors.darkTextBlue, fontSize: 15),
        ),
      ],
    );
  }
}
