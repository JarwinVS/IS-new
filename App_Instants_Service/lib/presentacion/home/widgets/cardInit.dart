import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

// ignore: must_be_immutable
class CardInit extends StatelessWidget {
  final String name;
  late String date1;
  late String date2;
  String imagen;
  void Function() ontap;

  CardInit(this.name, this.imagen, this.ontap);

  @override
  Widget build(BuildContext context) {
    final planetThumbnail = new Container(
      margin: new EdgeInsets.fromLTRB(0, 30.0, 0, 16.0),
      alignment: FractionalOffset.centerLeft,
      child: Image.network(
        imagen,
        width: 50,
        height: 50,
        fit: BoxFit.cover,
      ),
    );

    final baseTextStyle = const TextStyle(fontFamily: 'Poppins');
    final headerTextStyle = baseTextStyle.copyWith(
      color: reserveColors.blackSlidebar,
      fontSize: 20.0,
      fontWeight: FontWeight.w300,
    );

    final planetCardContent = new Container(
      margin: new EdgeInsets.fromLTRB(40.0, 30.0, 30.0, 16.0),
      constraints: new BoxConstraints.expand(),
      child: new Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          new Container(height: 4.0),
          new Text(
            name,
            style: headerTextStyle,
            overflow: TextOverflow.ellipsis,
          ),
          new Container(height: 10.0),
        ],
      ),
    );

    final planetCard = new GestureDetector(
      onTap: ontap,
      child: new Container(
        child: planetCardContent,
        height: 100.0,
        margin: new EdgeInsets.only(left: 25.0),
        decoration: new BoxDecoration(
          color: reserveColors.withe,
          shape: BoxShape.rectangle,
          borderRadius: new BorderRadius.circular(8.0),
          boxShadow: <BoxShadow>[
            new BoxShadow(
              color: Colors.black12,
              blurRadius: 10.0,
              offset: new Offset(0.0, 10.0),
            ),
          ],
        ),
      ),
    );

    return new Container(
      height: 100.0,
      margin: const EdgeInsets.symmetric(
        vertical: 10.0,
        horizontal: 40.0,
      ),
      child: new Stack(
        children: <Widget>[
          planetCard,
          planetThumbnail,
        ],
      ),
    );
  }
}
