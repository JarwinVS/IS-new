import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

// ignore: must_be_immutable
class SmallButtonWidget extends StatelessWidget {
  SmallButtonWidget({this.color, this.btnText, this.ontap});

  final Color? color;
  final String? btnText;
  void Function()? ontap;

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
          minWidth: 40.0,
          height: 50.0,
          onPressed: ontap,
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
