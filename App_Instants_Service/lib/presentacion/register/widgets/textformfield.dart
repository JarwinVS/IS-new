import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

// ignore: must_be_immutable
class texformfieldWidget extends StatefulWidget {
  final VoidCallback? onClicked;
  final TextEditingController _Controller;
  final String hintex;
  String nameValue;

  TextInputType types;
  int maxleng;

  texformfieldWidget(
    this.nameValue,
    this.types,
    this._Controller,
    this.hintex,
    this.maxleng, {
    this.onClicked,
  });

  @override
  State<texformfieldWidget> createState() => _ButtonWidgetState();
}

class _ButtonWidgetState extends State<texformfieldWidget> {
  @override
  Widget build(BuildContext context) => Container(
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
        padding: EdgeInsets.fromLTRB(0, 10, 0, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            TextFormField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Por favor ingrese la información';
                }

                return null;
              },
              textAlign: TextAlign.start,
              style: (TextStyle(
                  color: reserveColors.blackSlidebar,
                  fontWeight: FontWeight.w400)),
              keyboardType: widget.types,
              controller: widget._Controller,
              cursorColor: reserveColors.grayleter,
              maxLength: widget.maxleng,
              decoration: InputDecoration(
                hintText: widget.hintex,
                enabledBorder: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: reserveColors.darkTextBlue, width: 1.0),
                  borderRadius: BorderRadius.all(
                    Radius.circular(20.0),
                  ),
                ),

                fillColor: reserveColors.fontGray,
                filled: true,
                //   prefixIcon: Image.asset('images/icon_email.png'),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff114B5F), width: 1.0),
                  borderRadius: BorderRadius.all(
                    Radius.circular(20.0),
                  ),
                ),
              ),
              onChanged: (value) {
                widget.nameValue = value;
              },
            ),
          ],
        ),
      );
}
