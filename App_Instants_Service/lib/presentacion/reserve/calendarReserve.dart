import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:instant_service/presentacion/home/main_screen.dart';
import 'package:instant_service/presentacion/reserve/addReserve.dart';
import 'package:instant_service/presentacion/widgets/dialogWidget.dart';
import 'package:instant_service/presentacion/widgets/section_heading.dart';
import 'package:instant_service/presentacion/widgets/service_card.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/src/models/calificationModel.dart';
import 'package:instant_service/src/models/reservaUser.dart';
import 'package:instant_service/src/models/reserveModel.dart';
import 'package:instant_service/src/models/serviceUserModel.dart';
import 'package:instant_service/src/providers/reservaProvider.dart';
import 'package:instant_service/src/providers/servicesUserProvider.dart';
import 'package:instant_service/src/utilities/constant.dart';
import 'package:instant_service/util/events.dart';
import 'package:provider/provider.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:intl/intl.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

class TableServices extends StatefulWidget {
  final bool floating;
  final Function ontap;
  TableServices(this.ontap, this.floating);

  @override
  _TableServicesState createState() => _TableServicesState();
}

enum SingingCharacter { si, no }

const double pWidth = 392.7;

class _TableServicesState extends State<TableServices> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  RangeSelectionMode _rangeSelectionMode = RangeSelectionMode
      .toggledOff; // Can be toggled on/off by longpressing a date
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  List<ServiceUserModel>? listService;
  List<ReservaUserModel>? listReserva;
  List<ReservaUserModel>? listReserva2;
  List<ReservaModel>? listInfoReserva;
  String seleccionDomicilio = "";

  bool visibilyCalification = true;
  bool visibilityConfirmation = true;

  double? calification;
  bool load = false;
  SingingCharacter _character = SingingCharacter.si;

  bool loadData = true;

  @override
  void initState() {
    _selectedDay = _focusedDay;
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

// method that controls the selected day in the calendar

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;

        _rangeSelectionMode = RangeSelectionMode.toggledOff;
      });
    }
  }

  //load Service active in system
  Future loadServiceActive() async {
    await Provider.of<ServiceUserProvider>(context, listen: false)
        .getListServiceDispose();
    listService = Provider.of<ServiceUserProvider>(context, listen: false)
        .listServiceDispose;
    print("ññññññññññññññññññññññ");
    print(listService);
    if (listService == null) {
      loadData = false;
    }
  }

  void loadReserva1(String fecha) async {
    List<ReservaUserModel>? listReserva;
    await Provider.of<ReservaProvider>(context, listen: false)
        .getListReserva(fecha);
    listReserva =
        Provider.of<ReservaProvider>(context, listen: false).listReservas;
    load = false;

    if (listReserva != null && listReserva.isEmpty) {
      loadData = false;
    }
  }

  void loadReserva2(String fecha) async {
    List<ReservaUserModel>? listReserva2;

    await Provider.of<ReservaProvider>(context, listen: false)
        .getListReservaUser(fecha);
    listReserva2 =
        Provider.of<ReservaProvider>(context, listen: false).listReservas2;

    if (listReserva2 != null && listReserva2.isEmpty) {
      loadData = false;
    }
    load = false;
  }

  void loadInfoReserve(int idReserva, int idService) async {
    if (widget.floating == true) {
      visibilyCalification = false;
    } else
      visibilityConfirmation = false;

    await Provider.of<ReservaProvider>(context, listen: false)
        .getListReservaModel(idReserva);
    listInfoReserva =
        Provider.of<ReservaProvider>(context, listen: false).infoReserva!;

    _openPopup(context, idReserva, idService);
  }

  Future deleteReserva(int idReserva) async {
    bool respuesta;
    await Provider.of<ReservaProvider>(context, listen: false)
        .deleteService(idReserva);
    respuesta = Provider.of<ReservaProvider>(context, listen: false).respuesta!;

    if (respuesta == true) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => MainScreen()));
    }
  }

  void postCalification(
      int idService, double califications, String comments) async {
    CalificationServiceModel calification = new CalificationServiceModel(
        calification: califications, comment: comments, fkService: idService);

    await Provider.of<ServiceUserProvider>(context, listen: false)
        .postCalificationService(calification);

    var providerServ = Provider.of<ServiceUserProvider>(context, listen: false);

    if (providerServ.responseApi!.state == true) {
      setState(() {
        load = false;
      });
      print("3");

      Utilities.showAlertToastMsj(
          context, reserveColors.green, "Calificación efectuada");
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => MainScreen()));
    } else {
      setState(() {
        load = false;
      });
      Utilities.showAlertToastMsj(
          context, reserveColors.red, "No se pudo calificar");
    }
  }

  void confirmReservation(int idReserva, String seleccionDomicilio) async {
    if (seleccionDomicilio != "") {
      if (seleccionDomicilio == "no") {
        await Provider.of<ReservaProvider>(context, listen: false)
            .assitsReserve(idReserva);
      } else if (seleccionDomicilio == "si") {
        await Provider.of<ReservaProvider>(context, listen: false)
            .notAssitsReserve(idReserva);
      }

      var providerReserva =
          Provider.of<ReservaProvider>(context, listen: false);

      if (providerReserva.assist!.state = true) {
        Utilities.showAlertToastMsj(
            context, reserveColors.green, "Asistio a la reserva");
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => MainScreen()));
      } else {
        Utilities.showAlertToastMsj(
            context, reserveColors.red, "Inasistió a la reserva");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: new Visibility(
          visible: widget.floating,
          child: FloatingActionButton(
            onPressed: () {
              loadServiceActive();

              showModalBottomSheet<void>(
                  context: context,
                  builder: (context) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        ListTile(
                          leading: new Icon(Icons.add_task_sharp),
                          title: new Text('Selecciona el servicio'),
                        ),
                        Expanded(child: Consumer<ServiceUserProvider>(
                            builder: (context, snapshot, child) {
                          String formattedDate =
                              DateFormat('yyyy-MM-dd').format(_focusedDay);

                          if (snapshot.listServiceDispose == null) {
                            return loadData
                                ? Center(
                                    child: Container(
                                    width: 200,
                                    height: 100,
                                    child: Column(children: [
                                      CircularProgressIndicator(
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  Colors.lightBlue)),
                                    ]),
                                  ))
                                : Container(
                                    width: 300,
                                    height: 65,
                                    child: Column(children: [
                                      Text(
                                          "No se encuentran servicios activos"),
                                    ]));
                          } else {
                            return new Container(
                                padding:
                                    const EdgeInsets.fromLTRB(30, 10, 30, 0),
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  itemCount:
                                      snapshot.listServiceDispose!.length,
                                  //snapshot.listNew.length,
                                  padding: EdgeInsets.zero,
                                  scrollDirection: Axis.vertical,
                                  itemBuilder: (context, index) {
                                    return ServiceCard(
                                      title: snapshot.listServiceDispose![index]
                                          .serviceName!,
                                      visible: false,
                                      visible2: false,
                                      // subtitle: RoamData.ServiceCardItems[index].subtitle,
                                      content: snapshot
                                          .listServiceDispose![index]
                                          .nameServicePersona!,
                                      //   imagePath: RoamData.ServiceCardItems[index].imagePath,
                                      inconColor: reserveColors.fontGray,

                                      rating: snapshot
                                          .listServiceDispose![index]
                                          .calification!
                                          .toDouble(),
                                      ontap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                AddReserveScreen(
                                              snapshot
                                                  .listServiceDispose![index]
                                                  .idService!,
                                              formattedDate,
                                              true,
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ));
                          }
                        }))
                      ],
                    );
                  });
            },
            backgroundColor: reserveColors.buttonBlueOscure,
            child: const Icon(Icons.add),
          ),
        ),
        body: Column(children: [
          SpaceH12(),
          SectionHeading(
            title1: "Selecciona una fecha",
            hasTitle2: false,
          ),
          TableCalendar<Event>(
            availableCalendarFormats: const {
              CalendarFormat.month: 'Mes',
              CalendarFormat.week: 'Semana',
            },

            firstDay: kFirstDay,
            lastDay: kLastDay,
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            // rangeStartDay: _rangeStart,
            // rangeEndDay: _rangeEnd,
            calendarFormat: _calendarFormat,
            rangeSelectionMode: _rangeSelectionMode,
            locale: 'es_ES',
            eventLoader: null,
            startingDayOfWeek: StartingDayOfWeek.monday,
            calendarStyle: CalendarStyle(
              // Use `CalendarStyle` to customize the UI
              outsideDaysVisible: false,
            ),
            onDaySelected: _onDaySelected,
            onFormatChanged: (format) {
              if (_calendarFormat != format) {
                setState(() {
                  _calendarFormat = format;
                });
              }
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
          ),
          const SizedBox(height: 8.0),
          Container(
              width: 200,
              decoration: BoxDecoration(
                borderRadius: new BorderRadius.circular(15),
                shape: BoxShape.rectangle,
                color: reserveColors.cardblue,
                boxShadow: [
                  BoxShadow(
                      color: Colors.white,
                      offset: Offset(-4, -4),
                      blurRadius: 5,
                      spreadRadius: 2),
                  BoxShadow(
                      color: Colors.grey.shade300,
                      offset: Offset(4, 4),
                      blurRadius: 5,
                      spreadRadius: 1)
                ],
              ),
              // ignore: deprecated_member_use
              child: TextButton(
                onPressed: () {
                  String formattedDate =
                      DateFormat('yyyy-MM-dd').format(_focusedDay);
                  loadReserva1(formattedDate);
                  loadReserva2(formattedDate);
                  showModalBottomSheet<void>(
                    context: context,
                    builder: (context) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          ListTile(
                            leading: new Icon(Icons.add_task_sharp),
                            title: new Text('Reservas del día'),
                          ),
                          Expanded(
                            child: Consumer<ReservaProvider>(
                              builder: (context, snapshot, child) {
                                if (widget.floating == true) {
                                  if (snapshot.listReservas == null) {
                                    return loadData
                                        ? Center(
                                            child: Container(
                                            width: 200,
                                            height: 100,
                                            child: Column(children: [
                                              CircularProgressIndicator(
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                              Color>(
                                                          Colors.lightBlue)),
                                            ]),
                                          ))
                                        : Container(
                                            width: 300,
                                            height: 65,
                                            child: Column(children: [
                                              Text("No se encuentran reservas"),
                                            ]));
                                  } else {
                                    return Container(
                                        padding: const EdgeInsets.fromLTRB(
                                            30, 10, 30, 0),
                                        child: ListView.builder(
                                          primary: false,
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemCount: snapshot.listReservas ==
                                                  null
                                              ? 0
                                              : snapshot.listReservas!.length,
                                          itemBuilder: (BuildContext context,
                                              int index) {
                                            return Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 12.0,
                                                vertical: 4.0,
                                              ),
                                              decoration: BoxDecoration(
                                                border: Border.all(),
                                                borderRadius:
                                                    BorderRadius.circular(12.0),
                                              ),
                                              child: ListTile(
                                                onTap: () {
                                                  loadInfoReserve(
                                                    snapshot
                                                        .listReservas![index]
                                                        .idReserva!,
                                                    snapshot
                                                        .listReservas![index]
                                                        .idService!,
                                                  );
                                                },
                                                title: Text(
                                                    "${snapshot.listReservas![index].nameReservation}"),
                                                subtitle: Text(
                                                    "${snapshot.listReservas![index].hourReservation}"),
                                                trailing: Icon(
                                                    Icons
                                                        .assignment_turned_in_sharp,
                                                    color: reserveColors.green),
                                              ),
                                            );
                                          },
                                        ));
                                  }
                                } else {
                                  if (snapshot.listReservas2 == null) {
                                    return loadData
                                        ? Center(
                                            child: Container(
                                            width: 200,
                                            height: 100,
                                            child: Column(children: [
                                              CircularProgressIndicator(
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                              Color>(
                                                          Colors.lightBlue)),
                                            ]),
                                          ))
                                        : Container(
                                            width: 300,
                                            height: 65,
                                            child: Column(children: [
                                              Text("No se encuentran reservas"),
                                            ]));
                                  } else {
                                    return Container(
                                        padding: const EdgeInsets.fromLTRB(
                                            30, 10, 30, 0),
                                        child: ListView.builder(
                                          primary: false,
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemCount: snapshot.listReservas2 ==
                                                  null
                                              ? 0
                                              : snapshot.listReservas2!.length,
                                          itemBuilder: (BuildContext context,
                                              int index) {
                                            return Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 12.0,
                                                vertical: 4.0,
                                              ),
                                              decoration: BoxDecoration(
                                                border: Border.all(),
                                                borderRadius:
                                                    BorderRadius.circular(12.0),
                                              ),
                                              child: ListTile(
                                                onTap: () {
                                                  loadInfoReserve(
                                                    snapshot
                                                        .listReservas2![index]
                                                        .idReserva!,
                                                    snapshot
                                                        .listReservas2![index]
                                                        .idService!,
                                                  );
                                                },
                                                title: Text(
                                                    "${snapshot.listReservas2![index].nameReservation}"),
                                                subtitle: Text(
                                                    "${snapshot.listReservas2![index].hourReservation}"),
                                                trailing: Icon(
                                                    Icons
                                                        .assignment_turned_in_sharp,
                                                    color: reserveColors.green),
                                              ),
                                            );
                                          },
                                        ));
                                  }
                                }
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Text(
                  "Ver reservas",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff999999),
                  ),
                ),
              ))
        ]));
  }

  String info = '';
  _openPopup(context, int idReserva, int idService) {
    TextEditingController comment = TextEditingController();

    comment.text = "";
    Alert(
      context: context,
      title: "Información de la reserva",
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.fromLTRB(15, 10, 10, 0),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: const Color(0xfff8f8f8),
                    width: 1,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                        text: "Lugar: ",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                          color: reserveColors.darkTextBlue,
                          wordSpacing: 1,
                        ),
                      ),
                    ),
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                        text: "${listInfoReserva![0].reservationHome}",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.black,
                          wordSpacing: 1,
                        ),
                      ),
                    ),
                  ]),
                  SpaceH12(),
                  Row(children: [
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                        text: "Servicio: ",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                          color: reserveColors.darkTextBlue,
                          wordSpacing: 1,
                        ),
                      ),
                    ),
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                        text: "${listInfoReserva![0].serviceName}",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.black,
                          wordSpacing: 1,
                        ),
                      ),
                    ),
                  ]),
                  SpaceH12(),
                  Row(children: [
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                        text: "Nombre: ",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                          color: reserveColors.darkTextBlue,
                          wordSpacing: 1,
                        ),
                      ),
                    ),
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                        text: "${listInfoReserva![0].nameReservation}",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.black,
                          wordSpacing: 1,
                        ),
                      ),
                    ),
                  ]),
                  SpaceH12(),
                  Row(children: [
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                        text: "Hora: ",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                          color: reserveColors.darkTextBlue,
                          wordSpacing: 1,
                        ),
                      ),
                    ),
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                        text: "${listInfoReserva![0].hourReservation}",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.black,
                          wordSpacing: 1,
                        ),
                      ),
                    ),
                  ]),
                  SpaceH12(),
                  Row(children: [
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                        text: "Fecha: ",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                          color: reserveColors.darkTextBlue,
                          wordSpacing: 1,
                        ),
                      ),
                    ),
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                        text: "${listInfoReserva![0].dateReservaton}",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.black,
                          wordSpacing: 1,
                        ),
                      ),
                    ),
                  ]),
                  SpaceH20(),
                  visibilyCalification
                      ? Column(
                          children: [
                            Center(
                              child: RichText(
                                textAlign: TextAlign.justify,
                                text: TextSpan(
                                  text: "Calificar",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 14,
                                    color: reserveColors.darkTextBlue,
                                    wordSpacing: 1,
                                  ),
                                ),
                              ),
                            ),
                            SpaceH12(),
                            Center(
                              child: RatingBar.builder(
                                initialRating: 0,
                                itemSize: 30,
                                minRating: 1,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                itemCount: 5,
                                itemPadding:
                                    EdgeInsets.symmetric(horizontal: 4.0),
                                itemBuilder: (context, _) => Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                ),
                                onRatingUpdate: (rating) {
                                  calification = rating;
                                  print(rating);
                                },
                              ),
                            ),
                            SpaceH8(),
                            TextField(
                              controller: comment,
                              maxLines: 4,
                              decoration: InputDecoration(
                                  hintText: 'Comentario',
                                  border: OutlineInputBorder()),
                              onChanged: (value) {
                                setState(() {
                                  this.info = value;
                                });
                              },
                            ),
                          ],
                        )
                      : Container(),
                  visibilityConfirmation
                      ? Column(
                          children: [
                            Center(
                              child: RichText(
                                textAlign: TextAlign.justify,
                                text: TextSpan(
                                  text: "Asistió a la reserva",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 14,
                                    color: reserveColors.darkTextBlue,
                                    wordSpacing: 1,
                                  ),
                                ),
                              ),
                            ),
                            SpaceH12(),
                            Column(children: [
                              ListTile(
                                title: const Text('Si'),
                                leading: Radio<SingingCharacter>(
                                  value: SingingCharacter.si,
                                  groupValue: _character,
                                  onChanged: (SingingCharacter? value) {
                                    setState(() {
                                      _character = value!;
                                      seleccionDomicilio = "si";
                                    });
                                  },
                                ),
                              ),
                              ListTile(
                                title: const Text('No'),
                                leading: Radio<SingingCharacter>(
                                  value: SingingCharacter.no,
                                  groupValue: _character,
                                  onChanged: (SingingCharacter? value) {
                                    setState(() {
                                      _character = value!;
                                      seleccionDomicilio = "no";

                                      // ignore: unnecessary_statements
                                    });
                                  },
                                ),
                              ),
                            ])
                          ],
                        )
                      : Container(),
                ],
              ),
            ),
          ],
        ),
      ),
      buttons: [
        DialogButton(
          color: reserveColors.red,
          onPressed: () => showGeneralDialog(
            barrierDismissible: false,
            context: context,
            barrierColor: Colors.black54, // space around dialog
            transitionDuration: Duration(milliseconds: 800),
            transitionBuilder: (context, a1, a2, child) {
              return ScaleTransition(
                scale: CurvedAnimation(
                    parent: a1,
                    curve: Curves.elasticOut,
                    reverseCurve: Curves.easeOutCubic),
                child: CustomDialog(
                  // our custom dialog
                  title: "Seguro que desea eliminar la Reserva ?",
                  content: "",
                  positiveBtnText: "Confirmar",
                  negativeBtnText: "Cancelar",
                  positiveBtnPressed: () {
                    deleteReserva(idReserva);
                  },
                ),
              );
            },
            pageBuilder: (BuildContext context, Animation animation,
                Animation secondaryAnimation) {
              return Container();
            },
          ),
          child: Text(
            "Eliminar",
            style: TextStyle(color: reserveColors.withe, fontSize: 20),
          ),
        ),
        visibilyCalification
            ? load
                ? DialogButton(
                    onPressed: () {},
                    child: CircularProgressIndicator(
                      color: reserveColors.darkTextBlue,
                    ),
                  )
                : DialogButton(
                    color: reserveColors.buttonBlueMedium,
                    onPressed: () {
                      print("1");
                      postCalification(idService, calification!, comment.text);
                    },
                    child: load == false
                        ? Text(
                            "Calificar",
                            style: TextStyle(
                                color: reserveColors.withe, fontSize: 20),
                          )
                        : Center(
                            child: CircularProgressIndicator(),
                          ),
                  )
            : DialogButton(
                onPressed: () {
                  confirmReservation(idReserva, seleccionDomicilio);
                  Navigator.pop(context);
                },
                child: Text(
                  "Aceptar",
                  style: TextStyle(color: reserveColors.withe, fontSize: 20),
                ),
              ),
      ],
    ).show();
  }
}
