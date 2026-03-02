import 'package:flutter/material.dart';

class LargeButton extends StatelessWidget {
  LargeButton({this.color, this.btnText, this.textColor, this.onPressed});

  final Color? color;
  final String? btnText;
  final Color? textColor;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0),
      child: Material(
        elevation: 5.0,
        color: color,
        borderRadius: BorderRadius.circular(60.0),
        child: MaterialButton(
          onPressed: onPressed,
          minWidth: 300.0,
          height: 40.0,
          child: Text(
            btnText!,
            style: TextStyle(
              color: textColor,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}
