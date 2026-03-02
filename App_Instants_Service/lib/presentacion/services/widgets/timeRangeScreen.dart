import 'package:flutter/material.dart';
import 'package:time_range/time_range.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

class RangueWidget extends StatefulWidget {
//  String inicio, fin;
  //RangueWidget(this.inicio, this.fin);
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<RangueWidget> {
  static Color orange = reserveColors.historias;
  static Color dark = Color(0xFF333A47);
  static const double leftPadding = 50;

  final _defaultTimeRange = TimeRangeResult(
    TimeOfDay(hour: 14, minute: 50),
    TimeOfDay(hour: 15, minute: 20),
  );
  TimeRangeResult? _timeRange;

  @override
  void initState() {
    super.initState();
    _timeRange = _defaultTimeRange;
    //RangueWidget(
    //  _timeRange.start.format(context), _timeRange.end.format(context));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SizedBox(height: 30),
        TimeRange(
          fromTitle: Text(
            'Hora de inicio ',
            style: TextStyle(
                color: reserveColors.darkTextBlue,
                fontWeight: FontWeight.w100,
                fontSize: 14),
          ),
          toTitle: Text(
            'Hora de finalización ',
            style: TextStyle(
                color: reserveColors.darkTextBlue,
                fontWeight: FontWeight.w100,
                fontSize: 14),
          ),
          titlePadding: leftPadding,
          textStyle: TextStyle(
            fontWeight: FontWeight.normal,
            color: dark,
          ),
          activeTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: orange,
          ),
          borderColor: dark,
          activeBorderColor: dark,
          backgroundColor: Colors.transparent,
          activeBackgroundColor: dark,
          firstTime: TimeOfDay(hour: 8, minute: 00),
          lastTime: TimeOfDay(hour: 20, minute: 00),
          initialRange: _timeRange,
          timeStep: 5,
          timeBlock: 5,
          onRangeCompleted: (range) => setState(() => _timeRange = range),
        ),
        SizedBox(height: 30),
        if (_timeRange != null)
          Padding(
            padding: const EdgeInsets.only(top: 8.0, left: leftPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'El rango seleccionado es : ${_timeRange!.start.format(context)} - ${_timeRange!.end.format(context)}',
                  style: TextStyle(fontSize: 20, color: dark),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
      ],
    );
  }
}
