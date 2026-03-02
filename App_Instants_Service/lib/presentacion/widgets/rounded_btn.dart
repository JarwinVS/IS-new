import 'package:flutter/material.dart';

class RoundedButton extends StatelessWidget {
  RoundedButton({
    this.color,
    this.btnText,
    this.texColor,
    this.onPressed,
    this.width,
    this.height,
  });

  final Color? color;
  final Color? texColor;
  final String? btnText;
  final void Function()? onPressed;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.0),
      child: Material(
        //     elevation: 5.0,
        color: color,
        borderRadius: BorderRadius.circular(17.0),
        child: MaterialButton(
          onPressed: onPressed,
          minWidth: width,
          height: height,
          child: Text(
            btnText!,
            style: TextStyle(color: texColor),
          ),
        ),
      ),
    );
  }
}
