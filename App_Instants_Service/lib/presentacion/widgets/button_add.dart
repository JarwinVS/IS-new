import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

class AddButton extends StatelessWidget {
  AddButton({this.color, this.btnText, this.onPressed});

  final Color? color;
  final String? btnText;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.0),
      child: Material(
        //     elevation: 5.0,
        color: color,
        borderRadius: BorderRadius.circular(10.0),
        child: MaterialButton(
          // onPressed: onPressed,
          minWidth: 280.0,
          height: 50.0,
          onPressed: onPressed,
          child: Text(
            btnText!,
            style: TextStyle(
                color: reserveColors.withe,
                fontWeight: FontWeight.w600,
                fontSize: 20),
          ),
        ),
      ),
    );
  }
}
