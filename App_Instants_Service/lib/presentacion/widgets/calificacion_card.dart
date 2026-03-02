import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/util/values.dart';

import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class CalificationCard extends StatelessWidget {
  CalificationCard({
    this.width,
    this.height,
    this.title,
    this.content,
    this.ontap,
    this.ontap3,
    this.icon = Icons.mode_edit,
    this.rating,
    this.ontap2,
    this.borderRadius = const BorderRadius.all(
      const Radius.circular(
        Sizes.RADIUS_16,
      ),
    ),
    String? subtitle,
  });

  final double? width;
  final double? height;
  final Function? ontap;
  final Function? ontap2;
  final String? title;
  final Function? ontap3;
  final String? content;
  final IconData? icon;
  final double? rating;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    //double widthOfCard = assignWidth(context: context, fraction: 0.50);
    // double heightOfCard = assignHeight(context: context, fraction: 0.20);
    double kPadding = Sizes.PADDING_14;

    return InkWell(
      child: new Card(
        shape: RoundedRectangleBorder(borderRadius: borderRadius!),
        elevation: 6.0,
        color: reserveColors.fontGray,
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
                  Row(
                    children: [
                      RatingBar.builder(
                        initialRating: rating!,
                        maxRating: 5,
                        itemSize: 16,
                        itemCount: 5,
                        ignoreGestures: true,
                        direction: Axis.horizontal,
                        allowHalfRating: true,
                        unratedColor: RoamAppColors.grey50,
                        itemBuilder: (context, _) => Icon(
                          Icons.star,
                          color: reserveColors.buttonBlueMedium,
                        ),
                        onRatingUpdate: (_) {},
                      ),
                      SpaceW4(),
                      Text(
                        "$rating",
                        style: theme.textTheme.titleMedium!.copyWith(
                          color: RoamAppColors.grey200,
                        ),
                      ),
                      SpaceW4(),
                    ],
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
