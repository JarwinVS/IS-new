import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

// ignore: must_be_immutable
class TextfieldWithe extends StatelessWidget {
  TextfieldWithe({
    this.controler,
    this.tipo,
    this.initial,
    this.max,
    this.editable,
    this.validation,
  });

  bool? editable;
  TextEditingController? controler;
  int? max;
  bool? validation;
  final TextInputType? tipo;
  String? initial;

  @override
  Widget build(BuildContext context) {
    if (initial != null) {
      controler!.text = initial!;
    }
    return Container(
      child: TextFormField(
        readOnly: editable!,
        maxLength: max,
        style: (TextStyle(
            color: reserveColors.grayleter, fontWeight: FontWeight.w400)),
        validator: (value) {
          if (validation == true) {
            if (value.toString().isEmpty) {
              return ' Campo Requerido';
            }
          }
          return null;
        },
        keyboardType: tipo,
        cursorColor: reserveColors.grayleter,
        controller: controler,
        decoration: InputDecoration(
          filled: true,
          contentPadding: EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0),
            borderSide: BorderSide(
              color: reserveColors.fontGray,
              width: 3.0,
            ),
          ),

          fillColor: reserveColors.fontGray,
          //   prefixIcon: Image.asset('images/icon_email.png'),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0),
            borderSide: BorderSide(
              color: reserveColors.fontGray,
              width: 3.0,
            ),
          ),
        ),
      ),
    );
  }
}
