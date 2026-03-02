import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/presentacion/widgets/adaptive.dart';
import 'package:instant_service/util/values.dart';

class Card2 extends StatelessWidget {
  Card2({
    this.width,
    this.height,
    this.title,
    this.content,
    this.icon = Icons.mode_edit,
    this.rating,
    this.borderRadius = const BorderRadius.all(
      const Radius.circular(
        Sizes.RADIUS_16,
      ),
    ),
    String? subtitle,
  });

  final double? width;
  final double? height;
  final String? title;
  final String? content;
  final IconData? icon;
  final String? rating;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    double widthOfCard = assignWidth(context: context, fraction: 0.76);
    double heightOfCard = assignHeight(context: context, fraction: 0.21);
    double kPadding = Sizes.PADDING_14;

    return Container(
      width: (width ?? widthOfCard),
      height: (height ?? heightOfCard),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: borderRadius!),
        elevation: 6.0,
        color: reserveColors.withe,
        child: Container(
          padding: EdgeInsets.all(kPadding),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: borderRadius!,
                  ),
                  SpaceH8(),
                  Text(
                    title!,
                    style: theme.textTheme.titleSmall,
                  ),
                  SpaceH8(),
                  Text(
                    "$rating",
                    style: theme.textTheme.titleMedium!.copyWith(
                      color: RoamAppColors.grey200,
                    ),
                  ),
                  SpaceH8(),
                  Text(
                    content!,
                    style: theme.textTheme.bodyMedium!.copyWith(
                      color: RoamAppColors.grey200,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
