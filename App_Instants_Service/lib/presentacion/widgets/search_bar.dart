import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

class SearchBar extends StatelessWidget {
  SearchBar({this.searchControl, this.ontap});

  final TextEditingController? searchControl;
  final void Function(String)? ontap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: reserveColors.search,
        borderRadius: BorderRadius.all(
          Radius.circular(15.0),
        ),
      ),
      child: TextFormField(
        onChanged: ontap,
        style: TextStyle(
          fontSize: 20,
          color: Colors.blueGrey[300],
        ),
        decoration: InputDecoration(
          contentPadding:
              EdgeInsets.symmetric(vertical: 10.0, horizontal: 40.0),
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: reserveColors.darkTextBlue,
            ),
            borderRadius: BorderRadius.circular(15.0),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: reserveColors.fontGray,
            ),
            borderRadius: BorderRadius.circular(15.0),
          ),
          hintText: "Ingresa el nombre",
          prefixIcon: Icon(
            Icons.search,
            color: Colors.blueGrey[300],
          ),
          hintStyle: TextStyle(
            fontSize: 13.0,
            color: Colors.blueGrey[300],
          ),
        ),
        maxLines: 1,
        controller: searchControl,
      ),
    );
  }
}
