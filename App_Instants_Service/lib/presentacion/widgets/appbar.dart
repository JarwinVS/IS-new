import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

class MyCustomAppBar extends StatelessWidget implements PreferredSize {
  final AppBar? appBar;
  final Widget? bottomWidget;
  final double? height;

  const MyCustomAppBar({
    this.appBar,
    this.bottomWidget,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      child: Stack(
        children: [
          Container(
            color: reserveColors.blackSlidebar,
            child: appBar,
            height: height,
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Material(
              elevation: 0,
              child: bottomWidget,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget get child => this;

  @override
  Size get preferredSize => Size.fromHeight(height!);
}
