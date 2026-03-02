import 'package:flutter/material.dart';
import 'package:expansion_tile_card/expansion_tile_card.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

class ExpansionTileCardDemo extends StatefulWidget {
  final ListView? check;
  final String title;
  final String conte2;
  final String conte3;
  final String photo;
  final void Function() ontap;
  final void Function() ontap2;
  final String content;

  ExpansionTileCardDemo({
    required this.title,
    required this.content,
    this.check,
    required this.ontap,
    required this.ontap2,
    required this.conte2,
    required this.conte3,
    required this.photo,
  });

  @override
  _ExpansionTileCardDemoState createState() => _ExpansionTileCardDemoState();
}

class _ExpansionTileCardDemoState extends State<ExpansionTileCardDemo> {
  final GlobalKey<ExpansionTileCardState> cardA = new GlobalKey();

  final ButtonStyle flatButtonStyle = TextButton.styleFrom(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(4.0)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      child: ExpansionTileCard(
        baseColor: reserveColors.historias,
        expandedColor: Colors.cyan[50],
        key: cardA,
        leading: CircleAvatar(
          backgroundImage: NetworkImage(widget.photo),
        ),
        title: Text(
          widget.title,
          style: TextStyle(
            color: reserveColors.blackSlidebar,
            fontSize: 17,
            fontWeight: FontWeight.w300,
          ),
        ),
        subtitle: Text(
          widget.content,
          style: TextStyle(
            color: reserveColors.blackSlidebar,
            fontSize: 15,
            fontWeight: FontWeight.w300,
          ),
        ),
        children: <Widget>[
          Padding(
            padding: EdgeInsets.fromLTRB(10, 20, 20, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                constraints: BoxConstraints(maxHeight: 500.0),
                child: Text(
                  "Precio: " + widget.conte2,
                  style: TextStyle(
                    fontWeight: FontWeight.w100,
                    fontSize: 17,
                    color: reserveColors.darkTextBlue,
                  ),
                  maxLines: 2,
                  textAlign: TextAlign.left,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10, 10, 20, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                constraints: BoxConstraints(maxHeight: 500.0),
                child: Text(
                  widget.conte3,
                  style: TextStyle(
                    fontWeight: FontWeight.w100,
                    fontSize: 17,
                    color: reserveColors.darkTextBlue,
                  ),
                  maxLines: 2,
                  textAlign: TextAlign.left,
                ),
              ),
            ),
          ),
          ButtonBar(
            alignment: MainAxisAlignment.spaceAround,
            buttonHeight: 40.0,
            buttonMinWidth: 70.0,
            children: <Widget>[
              TextButton(
                style: flatButtonStyle,
                onPressed: widget.ontap,
                child: Column(
                  children: <Widget>[
                    Icon(
                      Icons.info,
                      color: reserveColors.darkTextBlue,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0),
                    ),
                    Text(
                      'Información',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: reserveColors.darkTextBlue,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                style: flatButtonStyle,
                onPressed: widget.ontap2,
                child: Column(
                  children: <Widget>[
                    Icon(
                      Icons.calendar_today,
                      color: reserveColors.darkTextBlue,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0),
                    ),
                    Text(
                      'Reservar',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: reserveColors.darkTextBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
