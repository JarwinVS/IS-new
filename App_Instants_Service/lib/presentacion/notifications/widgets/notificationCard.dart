import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';

class NotificationCard extends StatelessWidget {
  NotificationCard({
    this.height,
    this.width,
    this.padding,
    this.margin,
    this.color,
    this.title,
    this.content2,
    this.content3,
    this.headMainAxisAlignment = MainAxisAlignment.start,
    this.footerMainAxisAlignment = MainAxisAlignment.end,
    this.contentTextAlign = TextAlign.right,
    this.titleStyle,
    this.subtitleStyle,
    this.contentStyle,
    this.iconColor,
    this.content4,
  });

  final double? height;
  final double? width;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final String? title;

  final String? content2;
  final String? content3;
  final String? content4;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final TextStyle? contentStyle;

  final MainAxisAlignment? headMainAxisAlignment;
  final MainAxisAlignment? footerMainAxisAlignment;
  final TextAlign? contentTextAlign;

  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.all(
          Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 3,
            blurRadius: 3,
            offset: Offset(1, 2), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: headMainAxisAlignment!,
            children: [
              Flexible(
                fit: FlexFit.tight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          title!,
                          overflow: TextOverflow.clip,
                          style: titleStyle ?? theme.textTheme.titleSmall,
                        ),
                        SpaceW60(),
                        Text(
                          content4!,
                          maxLines: 1,
                          textAlign: TextAlign.end,
                          overflow: TextOverflow.visible,
                          style: contentStyle ??
                              theme.textTheme.bodyLarge!.copyWith(
                                fontSize: 13,
                              ),
                        ),
                      ],
                    ),
                    SpaceH8(),
                    Text(
                      content3!,
                      overflow: TextOverflow.visible,
                      style: titleStyle ?? theme.textTheme.titleSmall,
                    ),
                  ],
                ),
              )
            ],
          ),
          SpaceH8(),
        ],
      ),
    );
  }
}
