import 'package:flutter/material.dart';

import 'package:instant_service/presentacion/themes/theme.dart';

class EditButton extends StatelessWidget {
  EditButton({
    this.btnText,
    this.onPressed,
  });

  final Widget? btnText;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.0),
      child: Material(
        //     elevation: 5.0,
        color: reserveColors.fontGray,
        //borderRadius: BorderRadius.circular(17.0),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18.0),
            side: BorderSide(color: reserveColors.oscureleter)),
        child: MaterialButton(
            // onPressed: onPressed,

            minWidth: 150.0,
            height: 48.0,
            onPressed: onPressed,
            child: btnText),
      ),
    );
  }
}
