import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/home/main_screen.dart';

import 'package:instant_service/presentacion/services/addServicio_screen.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/appbar.dart';
import 'package:instant_service/presentacion/widgets/section_heading.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/presentacion/widgets/textfield_gray.dart';
import 'package:instant_service/presentacion/widgets/verifyConnection.dart';
import 'package:instant_service/src/models/ScheduleModel.dart';
import 'package:instant_service/src/models/reserveModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/providers/reservaProvider.dart';
import 'package:instant_service/src/utilities/constant.dart';
import 'package:instant_service/util/values.dart';
import 'package:provider/provider.dart';

import 'package:intl/intl.dart';

import 'dart:async';
import 'package:flutter/services.dart';
import 'package:connectivity/connectivity.dart';

const double kSidePadding = Sizes.PADDING_32;

// ignore: must_be_immutable
class AddReserveScreen extends StatefulWidget {
  int idService;
  String fecha;
  bool reservaUser;
  AddReserveScreen(this.idService, this.fecha, this.reservaUser);
  @override
  _AddReserveScreenState createState() => _AddReserveScreenState();
}

class _AddReserveScreenState extends State<AddReserveScreen>
    with TickerProviderStateMixin {
  List<SchuleModel>? listSchedule;
  List<dynamic>? listHourDispose;
  late AnimationController controller;
  TextEditingController user = TextEditingController();
  TextEditingController phone = TextEditingController();
  String _format = 'HH:mm';
  TextEditingController _formatCtrl = TextEditingController();
  SingingCharacter _character = SingingCharacter.no;
  String seleccionDomicilio = "no";
  String error = "";
  final _formKey = GlobalKey<FormState>();
  bool load = false;
  Session session = new Session();
  bool loadData = true;
  String selectedTime = "";
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  bool isOffline = false;
  int? timeService;
  Color colores = reserveColors.red;
  IconData icon = Icons.visibility_off;

  int? _choiceIndex;

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..addListener(() {
        setState(() {});
      });
    _formatCtrl.text = _format;

    controller.repeat(reverse: false);

    initConnectivity();
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
    super.initState();
  }

  Future<void> initConnectivity() async {
    ConnectivityResult result = ConnectivityResult.none;
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
      result = await _connectivity.checkConnectivity();
    } on PlatformException catch (e) {
      print(e.toString());
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) {
      return Future.value(null);
    }

    return _updateConnectionStatus(result);
  }

  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    switch (result) {
      case ConnectivityResult.wifi:
        isOffline = false;
        loadHorarioService();
        loadHourDispose();
        break;
      case ConnectivityResult.mobile:
        isOffline = false;
        loadHorarioService();
        loadHourDispose();
        break;
      case ConnectivityResult.none:
        setState(() => isOffline = true);

        break;
      default:
        setState(() => isOffline = true);

        break;
    }
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();

    controller.dispose();
    super.dispose();
  }

//this function load the schedule  of a reserve

  Future loadHorarioService() async {
    if (!isOffline) {
      await Provider.of<ReservaProvider>(context, listen: false)
          .getListSchedule(widget.idService);
      listSchedule =
          Provider.of<ReservaProvider>(context, listen: false).listSchule;
    }
  }

//this function load the hour reservates of a reserve
  Future loadHourDispose() async {
    if (!isOffline) {
      await Provider.of<ReservaProvider>(context, listen: false)
          .getListHourDispose(widget.idService, widget.fecha);
      listHourDispose =
          Provider.of<ReservaProvider>(context, listen: false).listHourDispose;

      if (listHourDispose == null) {
        loadData = false;
      }
    }
  }

  bool visibilityTypeService = false;
  bool visibilityDomicile = false;

//this function controls whether the view is from a user or from a client
  void viewDomicile() async {
    if (widget.reservaUser == true) {
      visibilityDomicile = true;
    }
  }

//this function insert reserva
  void postReserva() async {
    print(selectedTime);

    String formattedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    ReservaModel reserva = new ReservaModel(
      cancelationReservation: "no",
      idServie: widget.idService,
      dateReservaton: widget.fecha,
      hourReservation: selectedTime,
      domicileReservation: seleccionDomicilio,
      idUserReservation: session.idUser!,
      nameReservation: user.text,
      regitrarionDateReservation: formattedDate,
      timeReservation: timeService ?? 0,
      phone: phone.text,
    );

    print(reserva);
    if (!isOffline) {
      await Provider.of<ReservaProvider>(context, listen: false)
          .postReserva(reserva);
      var providerReserva =
          Provider.of<ReservaProvider>(context, listen: false);

      print(providerReserva.responseApi!.state);

      if (providerReserva.responseApi!.state!) {
        setState(() {
          load = false;
        });

        Utilities.showAlertToastMsj(
            context, reserveColors.green, "Reserva Creada");
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => MainScreen()));
      } else {
        setState(() {
          load = false;
        });
        Utilities.showAlertToastMsj(
            context, reserveColors.red, "No se puede crear la reserva");
      }
    }
  }

//this function validate that the time of the reservation is not previously reserved
  // bool validateHour(String date) {
  //   if (listHourDispose == null) {
  //     return false;
  //   } else {
  //     List<String> intList2 = listHourDispose.cast<String>();
  //     List<String> aux = [];

  //     if (intList2 != null) {
  //       for (int i = 0; i < intList2.length; i++) {
  //         if (date == intList2[i]) {
  //           aux.add(date);
  //         }
  //       }
  //     } else
  //       return false;

  //     print(intList2);
  //     print(date);
  //     print(aux);

  //     if (aux.length > 0) {
  //       return true;
  //     } else
  //       return false;
  //   }
  // }

  // bool validateMinutes(String date) {
  //   String auxs = date.substring(2, 5);

  //   if (listSchedule == null) {
  //     return false;
  //   } else {
  //     if (auxs != "00" || auxs != "30" || auxs != ":30" || auxs != ":00") {
  //       return false;
  //     } else
  //       return true;
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    // load method
    viewDomicile();

    return isOffline
        ? verifyConnection(context)
        : Scaffold(
            appBar: MyCustomAppBar(
              height: 80,
              appBar: AppBar(
                backgroundColor: reserveColors.blackSlidebar,
                title: Text("Instant Services",
                    style: TextStyle(
                      fontSize: 18,
                    )),
                leading: new IconButton(
                  icon: new Icon(Icons.arrow_back),
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (context) => MainScreen())),
                ),
              ),
            ),
            backgroundColor: reserveColors.withe,
            body: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: kSidePadding,
                  vertical: Sizes.PADDING_12,
                ),
                children: [
                  SpaceH20(),
                  SectionHeading(
                    title1: "Informacion reserva",
                    hasTitle2: false,
                  ),
                  SpaceH20(),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      visibilityDomicile
                          ? Column(children: [
                              Center(
                                child: Text(
                                  'Nombre del usuario',
                                  style: TextStyle(
                                      color: reserveColors.darkTextBlue,
                                      fontWeight: FontWeight.w100,
                                      fontSize: 12),
                                ),
                              ),
                              SpaceH12(),
                              TextfieldGray(
                                controler: user,
                                initial: "nombre del usuario",
                              ),
                              SpaceH12(),
                              Center(
                                child: Text(
                                  'Número de telefono',
                                  style: TextStyle(
                                      color: reserveColors.darkTextBlue,
                                      fontWeight: FontWeight.w100,
                                      fontSize: 12),
                                ),
                              ),
                              SpaceH12(),
                              TextfieldGray(
                                controler: phone,
                                initial: "número de telefono",
                                tipo: TextInputType.phone,
                              ),
                              SpaceH12(),
                              Center(
                                child: Text(
                                  'Lugar del servicio',
                                  style: TextStyle(
                                      color: reserveColors.darkTextBlue,
                                      fontWeight: FontWeight.w100,
                                      fontSize: 12),
                                ),
                              ),
                              SpaceH12(),
                              ListTile(
                                title: const Text('Vendra a mi ubicación'),
                                leading: Radio<SingingCharacter>(
                                  value: SingingCharacter.no,
                                  groupValue: _character,
                                  onChanged: (SingingCharacter? value) {
                                    setState(() {
                                      _character = value!;
                                      seleccionDomicilio = "no";
                                      visibilityTypeService = false;
                                    });
                                  },
                                ),
                              ),
                              SpaceH12(),
                              ListTile(
                                title: const Text('Ire a su Domicilio'),
                                leading: Radio<SingingCharacter>(
                                  value: SingingCharacter.si,
                                  groupValue: _character,
                                  onChanged: (SingingCharacter? value) {
                                    setState(() {
                                      _character = value!;
                                      seleccionDomicilio = "si";
                                      visibilityTypeService = true;

                                      // ignore: unnecessary_statements
                                    });
                                  },
                                ),
                              ),
                              SpaceH12(),
                              visibilityTypeService
                                  ? Column(children: [
                                      Center(
                                        child: Text(
                                          'Tiempo del domicilio (min)',
                                          style: TextStyle(
                                              color: reserveColors.darkTextBlue,
                                              fontWeight: FontWeight.w100,
                                              fontSize: 12),
                                        ),
                                      ),
                                      SpaceH12(),
                                      DropdownButtonFormField<int>(
                                        decoration: InputDecoration(
                                          filled: true,
                                          contentPadding: EdgeInsets.fromLTRB(
                                              20.0, 10.0, 20.0, 10.0),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15.0),
                                              borderSide: BorderSide(
                                                  color: reserveColors.fontGray,
                                                  width: 3.0)),

                                          fillColor: reserveColors.fontGray,
                                          //   prefixIcon: Image.asset('images/icon_email.png'),
                                          focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15.0),
                                              borderSide: BorderSide(
                                                  color: reserveColors.fontGray,
                                                  width: 3.0)),
                                        ),
                                        value: timeService,
                                        items: [10, 20, 30]
                                            .map((label) => DropdownMenuItem(
                                                  child: Text(label.toString()),
                                                  value: label,
                                                ))
                                            .toList(),
                                        onChanged: (value) {
                                          setState(() {
                                            timeService = value;
                                          });
                                        },
                                      ),
                                    ])
                                  : new Container(),
                            ])
                          : new Container(),

                      // selectedTime

                      Center(
                        child: Text(
                          'Seleccione la hora de la reserva',
                          style: TextStyle(
                              color: reserveColors.darkTextBlue,
                              fontWeight: FontWeight.w100,
                              fontSize: 12),
                        ),
                      ),
                      SpaceH12(),
                      Consumer<ReservaProvider>(
                        builder: (context, snapshot, child) {
                          if (snapshot.listHourDispose == null) {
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
                                          "No se encuentran horas disponibles"),
                                    ]));
                          } else {
                            return Container(
                              height: MediaQuery.of(context).size.height / 4,
                              child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: snapshot.listHourDispose == null
                                    ? 0
                                    : snapshot.listHourDispose!.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return Center(
                                    child: Wrap(
                                      spacing:
                                          8.0, // gap between adjacent chips
                                      runSpacing: 4.0, // gap between lines
                                      children: <Widget>[
                                        _buildChoiceChips(
                                          snapshot.listHourDispose![index],
                                          index,
                                        )
                                      ],
                                    ),
                                  );
                                },
                              ),
                            );
                          }
                        },
                      ),

                      SpaceH12(),
                      Padding(
                        padding: EdgeInsets.only(
                            top: 20, left: 60, right: 60, bottom: 5),
                        child: Center(
                          child: load
                              ? CircularProgressIndicator(
                                  color: reserveColors.darkTextBlue,
                                )
                              : Container(
                                  alignment: Alignment.center,
                                  child: SizedBox(
                                      width: double.infinity,
                                      height: 50,
                                      child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                reserveColors.darkTextBlue,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(48),
                                            ),
                                          ),
                                          child: load == false
                                              ? const Text(
                                                  'Agregar',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 18,
                                                  ),
                                                )
                                              : Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                ),
                                          onPressed: () async {
                                            if (_formKey.currentState!
                                                .validate()) {
                                              setState(() {
                                                load = true;
                                              });

                                              if (selectedTime != "") {
                                                postReserva();
                                              } else {
                                                load = false;

                                                error = "Seleccione una hora";
                                                Utilities.showAlertToast(
                                                    context,
                                                    reserveColors.red,
                                                    1);
                                              }
                                            } else {
                                              load = false;

                                              error = "Ingrese todos los datos";
                                              Utilities.showAlertToast(context,
                                                  reserveColors.red, 1);
                                            }
                                          }))),
                        ),
                      ),
                      Center(
                        child: Text(
                          '$error',
                          style: TextStyle(
                              color: reserveColors.red,
                              fontSize: 18,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ));
  }

  showMessage(
    BuildContext context,
    String message,
  ) =>
      showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              contentPadding: EdgeInsets.zero,
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 16,
                  ),
                  Icon(
                    Icons.warning,
                    color: Colors.amber,
                    size: 56,
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Text(
                      message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Color(0xFF231F20),
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      alignment: Alignment.center,
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(color: Color(0xFFE8ECF3)))),
                      child: Text(
                        'Cerrar',
                        style: TextStyle(
                            color: Color(0xFF2058CA),
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            );
          });
  bool selected = false;

  Widget _buildChoiceChips(String name, int index) {
    return ChoiceChip(
      elevation: 4,
      shadowColor: Colors.grey[50],
      padding: EdgeInsets.all(4),
      pressElevation: 15,
      label: Text(name),
      selected: _choiceIndex == index,
      selectedColor: reserveColors.buttonBlueMedium,
      onSelected: (bool selected) {
        setState(() {
          _choiceIndex = selected ? index : 0;
          selectedTime = name;
          print(selectedTime);
        });
      },
      backgroundColor: reserveColors.darkTextBlue,
      labelStyle: TextStyle(
          color: Colors.white, fontWeight: FontWeight.w400, fontSize: 17),
    );
  }
}
