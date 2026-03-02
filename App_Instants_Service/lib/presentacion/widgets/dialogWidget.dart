import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

class CustomDialog extends StatelessWidget {
  final String title, content, positiveBtnText, negativeBtnText;
  final GestureTapCallback positiveBtnPressed;

  CustomDialog({
    required this.title,
    required this.content,
    required this.positiveBtnText,
    required this.negativeBtnText,
    required this.positiveBtnPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: _buildDialogContent(context),
    );
  }

  Widget _buildDialogContent(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: <Widget>[
        Container(
          // Bottom rectangular box
          margin:
              EdgeInsets.only(top: 35), // to push the box half way below circle
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.only(
              top: 40, left: 20, right: 20), // spacing inside the box
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(
                height: 16,
              ),
              Text(
                content,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              ButtonBar(
                buttonMinWidth: 100,
                alignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  // ignore: deprecated_member_use
                  TextButton(
                    //  color: reserveColors.red,
                    child: Text(negativeBtnText,
                        style: TextStyle(
                            color: reserveColors.red,
                            fontWeight: FontWeight.w600,
                            fontSize: 14)),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  // ignore: deprecated_member_use
                  TextButton(
                    //  color: reserveColors.buttonBlueClare,
                    child: Text(positiveBtnText,
                        style: TextStyle(
                            color: reserveColors.buttonBlueMedium,
                            fontWeight: FontWeight.w600,
                            fontSize: 14)),
                    onPressed: positiveBtnPressed,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
