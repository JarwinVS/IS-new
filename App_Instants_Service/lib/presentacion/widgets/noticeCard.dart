import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/util/values.dart';

// ignore: must_be_immutable
class NoticeCard extends StatefulWidget {
  NoticeCard({
    this.width,
    this.height,
    this.title,
    this.content,
    this.ontap,
    this.ontap1,
    this.ontap2,
    this.icon = Icons.mode_edit,
    this.borderRadius = const BorderRadius.all(
      const Radius.circular(
        Sizes.RADIUS_16,
      ),
    ),
    String? subtitle,
  });

  final double? width;
  final double? height;
  final void Function()? ontap2;
  final String? title;

  final String? content;
  final IconData? icon;
  void Function()? ontap;
  void Function()? ontap1;

  final BorderRadiusGeometry borderRadius;

  @override
  _NoticeCardState createState() => _NoticeCardState();
}

class _NoticeCardState extends State<NoticeCard> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    //double heightOfCard = assignHeight(context: context, fraction: 0.16);
    double kPadding = Sizes.PADDING_14;

    return GestureDetector(
      onTap: () => widget.ontap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: widget.borderRadius),
        elevation: 6.0,
        color: reserveColors.fontGray,
        child: new InkWell(
          onTap: widget.ontap,
          child: Container(
            padding: EdgeInsets.all(kPadding),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: widget.borderRadius,
                    ),
                    SpaceH8(),
                    Row(
                      children: [
                        Text(
                          widget.title!,
                          style: theme.textTheme.titleSmall,
                        ),
                      ],
                    ),
                    SpaceH8(),
                    Padding(
                      padding: EdgeInsets.fromLTRB(170, 0, 20, 0),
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
                            onPressed: widget.ontap1,
                          ),
                        ),
                      ),
                    ),
                    SpaceH8(),
                    Text(
                      widget.content!,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        color: RoamAppColors.grey200,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(190, 0, 20, 0),
                  child: Container(
                    width: 20,
                    height: 20,
                    child: Center(
                      child: IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        color: reserveColors.darkTextBlue,
                        onPressed: widget.ontap2,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
