import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/presentacion/widgets/adaptive.dart';
import 'package:instant_service/util/values.dart';

// ignore: must_be_immutable
class DiscoverCard extends StatelessWidget {
  DiscoverCard({
    this.icon,
    this.isActive,
    this.colores,
    this.iconSize,
    this.title,
    this.hasIcon = false,
    this.titleStyle,
    this.backgroundColor,
    this.height,
    this.colorLeter,
    this.width,
    this.isAvailable = true,
    this.borderRadius = const BorderRadius.all(
      const Radius.circular(Sizes.RADIUS_12),
    ),
    this.onTap,
    this.imagen,
  });
  final bool? isActive;
  final IconData? icon;
  bool? isAvailable;
  final bool? hasIcon;
  Color? colores;
  final double? iconSize;
  final String? title;
  final TextStyle? titleStyle;
  final Color? backgroundColor;
  final double? height;
  final double? width;
  final BorderRadiusGeometry? borderRadius;
  final GestureTapCallback? onTap;
  String? imagen;
  Color? colorLeter;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    double widthOfCard = assignWidth(context: context, fraction: 0.3);
    double heightOfCard = assignHeight(context: context, fraction: 0.125);
    return InkWell(
      onTap: onTap,
      splashColor: reserveColors.buttonBlueMedium,
      child: Ink(
        width: width ?? widthOfCard,
        height: height ?? heightOfCard,
        decoration: BoxDecoration(color: colores, borderRadius: borderRadius),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              imagen!,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            SpaceH8(),
            Text(
              title!,
              style: titleStyle ??
                  theme.textTheme.titleSmall!.copyWith(
                    color: colorLeter,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
