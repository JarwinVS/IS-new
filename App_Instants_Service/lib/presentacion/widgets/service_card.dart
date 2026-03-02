import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/util/values.dart';

import 'package:flutter_rating_bar/flutter_rating_bar.dart';

// ignore: must_be_immutable
class ServiceCard extends StatelessWidget {
  ServiceCard({
    this.width,
    this.height,
    this.title,
    this.content,
    this.ontap,
    this.ontap3,
    this.inconColor,
    this.rating,
    this.icons,
    this.ontap2,
    this.visible,
    this.visible2,
    this.borderRadius = const BorderRadius.all(
      const Radius.circular(
        Sizes.RADIUS_16,
      ),
    ),
    String? subtitle,
  });

  final double? width;
  final double? height;
  final void Function()? ontap;
  final void Function()? ontap2;
  final String? title;
  final void Function()? ontap3;
  final String? content;
  final IconData? icons;
  final Color? inconColor;
  final double? rating;
  final BorderRadiusGeometry? borderRadius;
  bool? visible;
  bool? visible2;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    // double heightOfCard = assignHeight(context: context, fraction: 0.16);

    return InkWell(
      onTap: ontap,
      child: new Card(
        shape: RoundedRectangleBorder(borderRadius: borderRadius!),
        elevation: 6.0,
        color: reserveColors.fontGray,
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
                    Padding(
                      padding: EdgeInsets.fromLTRB(30, 10, 0, 0),
                      child: Text(
                        title!,
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    SpaceW12(),
                    Icon(
                      icons,
                      size: 12,
                      color: inconColor,
                    ),
                  ],
                ),
                SpaceH8(),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(30, 10, 0, 0),
                      child: Text(
                        "$rating",
                        style: theme.textTheme.titleMedium!.copyWith(
                          color: RoamAppColors.grey200,
                        ),
                      ),
                    ),
                    SpaceW4(),
                    RatingBar.builder(
                      initialRating: rating!,
                      maxRating: 5,
                      itemSize: Sizes.ICON_SIZE_12,
                      itemCount: 5,
                      ignoreGestures: true,
                      direction: Axis.horizontal,
                      allowHalfRating: true,
                      unratedColor: RoamAppColors.grey50,
                      itemBuilder: (context, _) => Icon(
                        Icons.star,
                        color: RoamAppColors.yellow,
                      ),
                      onRatingUpdate: (_) {},
                    ),
                    Opacity(
                      opacity: visible2! ? 1.0 : 0.0,
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(110, 10, 10, 10),
                        child: Container(
                          width: 35,
                          height: 35,
                          decoration: BoxDecoration(
                            color: reserveColors.fontGray,
                            borderRadius: const BorderRadius.all(
                              const Radius.circular(
                                Sizes.RADIUS_60,
                              ),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 3,
                                blurRadius: 2,
                                offset:
                                    Offset(0, 3), // changes position of shadow
                              ),
                            ],
                          ),
                          child: Center(
                            child: IconButton(
                              icon: const Icon(Icons.edit, size: 18),
                              color: reserveColors.blackSlidebar,
                              onPressed: ontap3,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SpaceW4(),
                  ],
                ),
                SpaceH8(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
