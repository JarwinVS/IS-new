import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/widgets/adaptive.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';

// ignore: must_be_immutable
class PostCard extends StatefulWidget {
  PostCard(
      {this.height,
      this.width,
      this.decoration,
      this.padding,
      this.margin,
      this.color,
      this.title,
      this.subTitle,
      this.content,
      this.content2,
      this.ontap,
      this.headMainAxisAlignment = MainAxisAlignment.start,
      this.footerMainAxisAlignment = MainAxisAlignment.end,
      this.contentTextAlign = TextAlign.right,
      this.titleStyle,
      this.subtitleStyle,
      this.contentStyle,
      this.iconColor,
      this.ontap2});

  final GestureTapCallback? ontap2;

  final double? height;
  final double? width;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final BoxDecoration? decoration;
  final Color? color;
  final String? title;
  final String? subTitle;
  final String? content;
  final String? content2;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final TextStyle? contentStyle;
  void Function()? ontap;
  final MainAxisAlignment? headMainAxisAlignment;
  final MainAxisAlignment? footerMainAxisAlignment;
  final TextAlign? contentTextAlign;

  final Color? iconColor;

  @override
  _PostCardState createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return InkWell(
      onTap: widget.ontap2,
      child: new Container(
        margin: const EdgeInsets.symmetric(
          vertical: 10.0,
          horizontal: 10,
        ),
        width: widget.width,
        height: widget.height ?? assignHeight(context: context, fraction: 0.3),
        padding: const EdgeInsets.fromLTRB(20, 20, 40, 10),
        decoration: widget.decoration ??
            BoxDecoration(
              color: widget.color,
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
        child: Container(
          alignment: Alignment.centerLeft,
          child: Column(
            children: [
              Container(
                  child: Text(
                    widget.title!,
                    style: widget.titleStyle ?? theme.textTheme.titleSmall,
                  ),
                  alignment: Alignment.centerLeft),
              SpaceH16(),
              Container(
                  child: Text(
                    "${widget.content} meses",
                    maxLines: 1,
                    textAlign: widget.contentTextAlign,
                    style: widget.contentStyle ??
                        theme.textTheme.bodyLarge!.copyWith(
                          fontSize: 20,
                        ),
                  ),
                  alignment: Alignment.centerLeft),
              Container(
                  child: Text(
                    "${widget.content2}",
                    maxLines: 1,
                    textAlign: widget.contentTextAlign,
                    style: widget.contentStyle ??
                        theme.textTheme.bodyLarge!.copyWith(
                          fontSize: 40,
                        ),
                  ),
                  alignment: Alignment.centerRight)
            ],
          ),
        ),
      ),
    );
  }
}
