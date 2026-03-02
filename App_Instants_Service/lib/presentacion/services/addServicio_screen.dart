import 'dart:async';

import 'package:connectivity/connectivity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:instant_service/presentacion/services/service_screen.dart';
import 'package:instant_service/presentacion/widgets/button_add.dart';
import 'package:instant_service/presentacion/widgets/textfield_withe.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/appbar.dart';
import 'package:instant_service/presentacion/widgets/verifyConnection.dart';
import 'package:instant_service/src/providers/servicesProvider.dart';
import 'package:time_range/time_range.dart';
import 'package:instant_service/presentacion/widgets/section_heading.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/presentacion/widgets/adaptive.dart';
import 'package:instant_service/src/models/categoriaServicioModel.dart';
import 'package:instant_service/src/models/serviceModel.dart';
import 'package:instant_service/src/models/typeService_model.dart';
import 'package:instant_service/src/providers/categoryProvider.dart';
import 'package:instant_service/src/providers/servicesUserProvider.dart';
import 'package:instant_service/src/services/typeService.dart';
import 'package:instant_service/src/utilities/constant.dart';
import 'package:instant_service/util/values.dart';
import 'package:provider/provider.dart';

const double kSidePadding = Sizes.PADDING_24;
const double kButtonWidth = Sizes.WIDTH_56;

class AddServicioScreen extends StatefulWidget {
  @override
  _AddServicioScreen createState() => _AddServicioScreen();
}

enum SingingCharacter { si, no }

class _AddServicioScreen extends State<AddServicioScreen> {
  List<TextEditingController> _controllers =
      List.generate(7, (index) => TextEditingController());
  //final listarCategoriaServicioProvider = ListarCategoriaServicioProvider();
  int selectedIndex = -1;
  int? seleccion2;
  int? seleccion;
  int? serviceSeleted;
  String? timeService;
  String seleccionType = "";
  bool? load;
  final _formKey = GlobalKey<FormState>();

  final listarTipoServicioProvider = CategoryServiceProvider();
  List<TypeService> data = <TypeService>[];
  // final listarTipoServicio = TypeService();
  String fechaNacimiento = "";

  SingingCharacter _character = SingingCharacter.si;
  bool seleccionDomicilio = true;
  static const double leftPadding = 50;

  final _defaultTimeRange = TimeRangeResult(
    TimeOfDay(hour: 8, minute: 00),
    TimeOfDay(hour: 18, minute: 00),
  );
  TimeRangeResult? _timeRange;

  final Connectivity _connectivity = Connectivity();
  // ignore: unused_field
  // ignore: cancel_subscriptions
  bool isOffline = false;

  @override
  void initState() {
    super.initState();
    initConnectivity();
    _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);

    _timeRange = _defaultTimeRange;
  }

  int? auxCategory;
  bool visibilityTypeService = false;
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
        loadCategory();

        break;
      case ConnectivityResult.mobile:
        isOffline = false;
        loadCategory();

        break;
      case ConnectivityResult.none:
        setState(() => isOffline = true);
        break;
      default:
        setState(() => isOffline = true);

        break;
    }
  }

  void _changed(bool visibility, String field) {
    setState(() {
      if (field == "type") {
        visibilityTypeService = visibility;
      }
    });
  }

  List<DropdownMenuItem<String>> get dropdownItems {
    List<DropdownMenuItem<String>> menuItems = [
      DropdownMenuItem(child: Text("30 min"), value: "30"),
      DropdownMenuItem(child: Text("1 hora"), value: "60"),
      DropdownMenuItem(child: Text("1 hora y 30 minutos"), value: "90"),
      DropdownMenuItem(child: Text("2 horas "), value: "120"),
      DropdownMenuItem(child: Text("2 horas y 30 minutos"), value: "150"),
      DropdownMenuItem(child: Text("3 horas"), value: "180"),
      DropdownMenuItem(child: Text("3 horas y 30 minutos "), value: "210"),
      DropdownMenuItem(child: Text("4 horas "), value: "240"),
      DropdownMenuItem(child: Text("4 horas y 30 minutos "), value: "270"),
      DropdownMenuItem(child: Text("5 horas "), value: "300"),
      DropdownMenuItem(child: Text("5 horas y 30 minutos"), value: "330"),
      DropdownMenuItem(child: Text("6 horas "), value: "360"),
      DropdownMenuItem(child: Text("6 horas y 30 minutos"), value: "390"),
      DropdownMenuItem(child: Text("7 horas "), value: "420"),
      DropdownMenuItem(child: Text("7 horas y 30 minutos"), value: "450"),
      DropdownMenuItem(child: Text("8 horas "), value: "480"),
    ];
    return menuItems;
  }

  int contador = 0;
  List<CategoriaServicioModel>? listCategoryService;
  List<TypeService>? listTypeService;

  Future loadCategory() async {
    await Provider.of<CategoryServiceProvider>(context, listen: false)
        .getListCategory();
    listCategoryService =
        Provider.of<CategoryServiceProvider>(context, listen: false)
            .listCategoryService;
  }

  void loadTypeService(int idCateogry) async {
    await Provider.of<ServiceProvider>(context, listen: false)
        .getListTypeService(idCateogry);
    listTypeService =
        Provider.of<ServiceProvider>(context, listen: false).listTypeService;
  }

  bool funcion = true;
  Color selecciono = reserveColors.green;
  Color nature = reserveColors.blackSlidebar;
  BorderRadiusGeometry? borderRadius;

  Color colors = reserveColors.search;

  void postService() async {
    ServiceModel service = new ServiceModel(
      serviceName: _controllers[0].text,
      serviceDescription: _controllers[1].text,
      servicePrice: int.parse(_controllers[2].text),
      timeService: int.parse(timeService!),
      starhour: "${_timeRange!.start.hour}:${_timeRange!.start.minute}",
      finhour: "${_timeRange!.end.hour}:${_timeRange!.end.minute}",
      typeService: seleccion,
      domicilio: seleccionDomicilio,
      calification: 0,
      local: _controllers[3].text,
    );
    print("++++++++++++++++++++++++++");
    print(seleccion);

    await Provider.of<ServiceUserProvider>(context, listen: false)
        .postService(service);
    var providerServ = Provider.of<ServiceUserProvider>(context, listen: false);

    if (providerServ.responseApi!.state!) {
      setState(() {
        load = false;
      });

      Utilities.showAlertToastMsj(
          context, reserveColors.green, "Servicio Creado");
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => ServiceScreen()));
      //  MyNavigator.goToFarm(context);
    } else {
      setState(() {
        load = false;
      });
      Utilities.showAlertToastMsj(
          context, reserveColors.red, "No se puede crear el servicio");
    }
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    double widthOfCard = assignWidth(context: context, fraction: 0.3);
    double heightOfCard = assignHeight(context: context, fraction: 0.125);
    return isOffline
        ? verifyConnection(context)
        : PopScope(
            // ignore: missing_return
            onPopInvoked: (_) async {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => ServiceScreen()));
            },
            child: Scaffold(
                appBar: MyCustomAppBar(
                  height: 80,
                  appBar: AppBar(
                    backgroundColor: reserveColors.blackSlidebar,
                    title: Text("Instant Services",
                        style: TextStyle(
                          fontSize: 18,
                        )),
                  ),
                ),
                body: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: kSidePadding,
                    vertical: 0,
                  ),
                  children: [
                    SpaceH24(),
                    SectionHeading(
                      title1: "Seleccione la categoría",
                    ),
                    SpaceH24(),
                    Container(
                        height: assignHeight(context: context, fraction: 0.125),
                        child: Consumer<CategoryServiceProvider>(
                            builder: (context, snapshot, child) {
                          if (snapshot.listCategoryService == null) {
                            return Center(
                              child: Container(
                                width: 40,
                                height: 40,
                                child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.lightBlue)),
                              ),
                            );
                          } else {
                            return ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: snapshot.listCategoryService!.length,
                              itemBuilder: (BuildContext context, int index) {
                                return InkWell(
                                  splashColor: reserveColors.buttonBlueMedium,
                                  onTap: () => setState(
                                    () {
                                      setState(() {
                                        selectedIndex = index;
                                        seleccion = null;
                                        serviceSeleted = snapshot
                                            .listCategoryService![index].id;
                                        auxCategory = serviceSeleted;
                                        loadTypeService(serviceSeleted!);
                                      });

                                      print(serviceSeleted);
                                      visibilityTypeService
                                          // ignore: unnecessary_statements
                                          ? null
                                          : _changed(true, "type");
                                    },
                                  ),
                                  child: Container(
                                    width: widthOfCard,
                                    height: heightOfCard,
                                    decoration: BoxDecoration(
                                      color: reserveColors.fontGray,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Tooltip(
                                      message: snapshot
                                          .listCategoryService![index].name,
                                      preferBelow: false,
                                      child: Card(
                                        color: reserveColors.search,
                                        shape: (selectedIndex == index)
                                            ? RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                side: BorderSide(
                                                    color: reserveColors
                                                        .darkTextBlue))
                                            : null,
                                        // elevation: 5,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.network(
                                              snapshot
                                                  .listCategoryService![index]
                                                  .imagen!,
                                              width: 50,
                                              height: 50,
                                              fit: BoxFit.cover,
                                            ),
                                            SpaceH8(),
                                            Text(
                                              snapshot
                                                  .listCategoryService![index]
                                                  .name!,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.center,
                                              //maxLines: 2,
                                              style: theme.textTheme.titleSmall!
                                                  .copyWith(
                                                color: nature,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return SpaceW8();
                              },
                            );
                          }
                        })),
                    SpaceH24(),
                    Form(
                      key: _formKey,
                      child: Container(
                        margin:
                            EdgeInsets.symmetric(vertical: 3, horizontal: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            visibilityTypeService
                                ? Container(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        FutureBuilder<List<TypeService>?>(
                                            future: ListarTipoServicioService
                                                .instance
                                                .getTipoServicio(
                                                    serviceSeleted!),
                                            builder: (context, snapshot) {
                                              print(snapshot.data);
                                              if (snapshot.data == null) {
                                                return Container(
                                                    alignment:
                                                        Alignment.topCenter,
                                                    margin: EdgeInsets.all(20),
                                                    child:
                                                        LinearProgressIndicator(
                                                            value: 0.7,
                                                            backgroundColor:
                                                                reserveColors
                                                                    .grayborder,
                                                            color: reserveColors
                                                                .darkTextBlue));
                                              }

                                              if (auxCategory == null) {
                                                return Container(
                                                    alignment:
                                                        Alignment.topCenter,
                                                    margin: EdgeInsets.all(20),
                                                    child: Row(
                                                      children: [
                                                        Icon(
                                                          Icons.done,
                                                          color: reserveColors
                                                              .green,
                                                        ),
                                                        SpaceW12(),
                                                        Text("$seleccionType"),
                                                      ],
                                                    ));
                                              }

                                              return DropdownButtonFormField(
                                                validator: (value) {
                                                  if (value == null) {
                                                    return 'Por favor seleccione el tipo de servicio';
                                                  }
                                                  return null;
                                                },
                                                decoration: InputDecoration(
                                                  filled: true,
                                                  contentPadding:
                                                      EdgeInsets.fromLTRB(20.0,
                                                          10.0, 20.0, 10.0),
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      15.0),
                                                          borderSide: BorderSide(
                                                              color:
                                                                  reserveColors
                                                                      .fontGray,
                                                              width: 3.0)),

                                                  fillColor:
                                                      reserveColors.fontGray,
                                                  //   prefixIcon: Image.asset('images/icon_email.png'),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      15.0),
                                                          borderSide: BorderSide(
                                                              color:
                                                                  reserveColors
                                                                      .fontGray,
                                                              width: 3.0)),
                                                  hintText: 'Tipo de Servicio ',
                                                ),
                                                value: seleccion,
                                                onChanged:
                                                    (int? newValue) async {
                                                  setState(() {
                                                    seleccion = newValue;
                                                    auxCategory = null;
                                                  });
                                                  print(
                                                      "-------------------------");
                                                  print(seleccion);
                                                },
                                                items: snapshot.data!.map((e) {
                                                  return DropdownMenuItem(
                                                    child: new Text(e.name!),
                                                    value: e.id,
                                                    onTap: () {
                                                      seleccionType = e.name!;
                                                    },
                                                  );
                                                }).toList(),
                                              );
                                            }),
                                      ],
                                    ),
                                  )
                                : new Container(),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0, 20, 20, 8),
                              child: Text(
                                'Nombre del servicio',
                                style: TextStyle(
                                    color: reserveColors.darkTextBlue,
                                    fontWeight: FontWeight.w100,
                                    fontSize: 14),
                              ),
                            ),
                            TextfieldWithe(
                                max: 15,
                                controler: _controllers[0],
                                tipo: TextInputType.text,
                                editable: false,
                                validation: true),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0, 20, 20, 8),
                              child: Text(
                                'Descripción',
                                style: TextStyle(
                                    color: reserveColors.darkTextBlue,
                                    fontWeight: FontWeight.w100,
                                    fontSize: 14),
                              ),
                            ),
                            TextfieldWithe(
                                controler: _controllers[1],
                                tipo: TextInputType.text,
                                editable: false,
                                validation: true),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0, 20, 20, 8),
                              child: Text(
                                'Costo',
                                style: TextStyle(
                                    color: reserveColors.darkTextBlue,
                                    fontWeight: FontWeight.w100,
                                    fontSize: 14),
                              ),
                            ),
                            TextfieldWithe(
                                controler: _controllers[2],
                                tipo: TextInputType.phone,
                                editable: false,
                                validation: true),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0, 20, 20, 8),
                              child: Text(
                                'Direccón del local',
                                style: TextStyle(
                                    color: reserveColors.darkTextBlue,
                                    fontWeight: FontWeight.w100,
                                    fontSize: 14),
                              ),
                            ),
                            TextfieldWithe(
                                controler: _controllers[3],
                                tipo: TextInputType.text,
                                editable: false,
                                validation: false),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0, 20, 20, 8),
                              child: Text(
                                'Servicio a domicilio',
                                style: TextStyle(
                                    color: reserveColors.darkTextBlue,
                                    fontWeight: FontWeight.w100,
                                    fontSize: 14),
                              ),
                            ),
                            ListTile(
                              title: const Text('Si'),
                              leading: Radio<SingingCharacter>(
                                value: SingingCharacter.si,
                                groupValue: _character,
                                onChanged: (SingingCharacter? value) {
                                  setState(() {
                                    _character = value!;
                                    seleccionDomicilio = true;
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
                                    seleccionDomicilio = false;
                                  });
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0, 20, 20, 8),
                              child: Text(
                                'Duración del servicio en minutos',
                                style: TextStyle(
                                    color: reserveColors.darkTextBlue,
                                    fontWeight: FontWeight.w100,
                                    fontSize: 14),
                              ),
                            ),
                            DropdownButtonFormField<String>(
                              validator: (value) {
                                if (value == null) {
                                  return 'Por favor seleccine la duración del servicio';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                filled: true,
                                contentPadding:
                                    EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
                                enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15.0),
                                    borderSide: BorderSide(
                                        color: reserveColors.fontGray,
                                        width: 3.0)),

                                fillColor: reserveColors.fontGray,
                                //   prefixIcon: Image.asset('images/icon_email.png'),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15.0),
                                    borderSide: BorderSide(
                                        color: reserveColors.fontGray,
                                        width: 3.0)),
                              ),
                              value: timeService,
                              items: dropdownItems,
                              onChanged: (value) {
                                setState(() {
                                  print(value);
                                  timeService = value;
                                });
                              },
                            ),
                            SpaceH12(),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0, 20, 20, 8),
                              child: Text(
                                'Rango en el que se prestará el servicio',
                                style: TextStyle(
                                    color: reserveColors.darkTextBlue,
                                    fontWeight: FontWeight.w100,
                                    fontSize: 14),
                              ),
                            ),
                            SpaceH30(),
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
                                color: reserveColors.darkTextBlue,
                              ),
                              activeTextStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: reserveColors.withe,
                              ),
                              borderColor: reserveColors.darkTextBlue,
                              activeBorderColor: reserveColors.darkTextBlue,
                              backgroundColor: Colors.transparent,
                              activeBackgroundColor: reserveColors.darkTextBlue,
                              firstTime: TimeOfDay(hour: 8, minute: 00),
                              lastTime: TimeOfDay(hour: 20, minute: 00),
                              initialRange: _timeRange,
                              timeStep: 10,
                              timeBlock: 30,
                              onRangeCompleted: (range) =>
                                  setState(() => _timeRange = range),
                            ),
                            SizedBox(height: 30),
                            if (_timeRange != null)
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 8.0, left: leftPadding),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      'El rango seleccionado es : ${_timeRange!.start.format(context)} - ${_timeRange!.end.format(context)}',
                                      style: TextStyle(
                                          fontSize: 20,
                                          color: reserveColors.darkTextBlue),
                                    ),
                                    SizedBox(height: 20),
                                  ],
                                ),
                              ),
                            Center(
                              child: AddButton(
                                btnText: "Guardar",
                                color: reserveColors.darkTextBlue,
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    setState(() {
                                      load = true;
                                    });
                                    postService();
                                  } else {
                                    Utilities.showAlertToast(
                                        context, reserveColors.red, 5);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                )));
  }
}
