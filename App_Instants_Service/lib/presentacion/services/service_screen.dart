import 'dart:async';

import 'package:connectivity/connectivity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:instant_service/presentacion/home/main_screen.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/adaptive.dart';
import 'package:instant_service/presentacion/widgets/appbar.dart';
import 'package:instant_service/presentacion/widgets/buttonSmall.dart';
import 'package:instant_service/presentacion/widgets/calificacion_card.dart';
import 'package:instant_service/presentacion/widgets/dialogWidget.dart';
import 'package:instant_service/presentacion/widgets/service_card.dart';
import 'package:instant_service/presentacion/widgets/section_heading.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/presentacion/widgets/textfield_withe.dart';
import 'package:instant_service/presentacion/widgets/verifyConnection.dart';
import 'package:instant_service/src/models/calificationModel.dart';
import 'package:instant_service/src/models/categoriaServicioModel.dart';
import 'package:instant_service/src/models/informatioRerveDaysModel.dart';
import 'package:instant_service/src/models/serviceUserModel.dart';
import 'package:instant_service/src/models/serviceModel.dart';
import 'package:instant_service/src/models/typeService_model.dart';
import 'package:instant_service/src/providers/categoryProvider.dart';
import 'package:instant_service/src/providers/servicesUserProvider.dart';

import 'package:instant_service/src/utilities/constant.dart';
import 'package:instant_service/util/values.dart';
import 'package:provider/provider.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

import 'addServicio_screen.dart';

const double kSidePadding = Sizes.PADDING_32;

class ServiceScreen extends StatefulWidget {
  @override
  _ServiceScreenState createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen>
    with TickerProviderStateMixin {
  List<ServiceUserModel>? listService;
  final _formKey = GlobalKey<FormState>();

  List<TextEditingController> _controllers =
      List.generate(7, (index) => TextEditingController());
  int? seleccion2;
  int? seleccion;
  List<CategoriaServicioModel>? listCategoryService;
  List<CalificationServiceModel>? listCalification;
  List<TypeService>? listTypeService;

  String? seleccionDomicilio;
  final listarTipoServicioProvider = CategoryServiceProvider();
  List<TypeService> data = <TypeService>[];
  int? timeService;
  bool load = false;
  int? idService;
  int? auxCategory;
  int? serviceSeleted;
  String seleccionType = "";
  InfoReservedaysModel? infoReserveService;
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  bool isOffline = false;

  bool loadData = true;

  @override
  void initState() {
    initConnectivity();
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
    super.initState();
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();

    super.dispose();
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
        loadService();

        break;
      case ConnectivityResult.mobile:
        isOffline = false;
        loadService();

        break;
      case ConnectivityResult.none:
        setState(() => isOffline = true);
        break;
      default:
        setState(() => isOffline = true);

        break;
    }
  }

  Future loadService() async {
    await Provider.of<ServiceUserProvider>(context, listen: false)
        .getListService();
    listService =
        Provider.of<ServiceUserProvider>(context, listen: false).listService;

    if (listService == null) {
      loadData = false;
    }
  }

  Future deleteService(int idService) async {
    print("entro a delete");
    await Provider.of<ServiceUserProvider>(context, listen: false)
        .deleteService(idService);
  }

  Future loadCategory() async {
    await Provider.of<CategoryServiceProvider>(context, listen: false)
        .getListCategory();
    listCategoryService =
        Provider.of<CategoryServiceProvider>(context, listen: false)
            .listCategoryService;
  }

  void setUserUpdate() async {
    bool domicile;
    if (seleccionDomicilio == "si") {
      domicile = true;
    } else {
      domicile = false;
    }
    ServiceModel serviceUser = new ServiceModel(
        serviceName: _controllers[0].text,
        serviceDescription: _controllers[1].text,
        typeService: seleccion,
        servicePrice: int.parse(_controllers[2].text),
        domicilio: domicile,
        local: _controllers[3].text,
        timeService: timeService);

    await Provider.of<ServiceUserProvider>(context, listen: false)
        .setUserUpdate(serviceUser, idService!);

    var providerProfile =
        Provider.of<ServiceUserProvider>(context, listen: false).responseApi;

    if (providerProfile!.state!) {
      setState(() {
        load = false;
      });

      Utilities.showAlertToastMsj(
          context, reserveColors.green, "Se actualizo el servicio");
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => ServiceScreen()));
    } else {
      setState(() {
        load = false;
      });
      Utilities.showAlertToastMsj(
          context, reserveColors.red, "No se pudo actualizar");
    }
  }

  void loadCalification(int idService) async {
    await Provider.of<ServiceUserProvider>(context, listen: false)
        .getCalificationService(idService);

    listCalification = Provider.of<ServiceUserProvider>(context, listen: false)
        .lisCalification;

    if (listCalification == null) {
      loadData = false;
    }
  }

  void loadinforReservaService(int idService) async {
    infoReserveService = new InfoReservedaysModel();
    await Provider.of<ServiceUserProvider>(context, listen: false)
        .getInforReserveService(idService);

    infoReserveService =
        Provider.of<ServiceUserProvider>(context, listen: false)
            .infoReserveService;
    if (infoReserveService != null) {
      _openPopup(context, infoReserveService!.ayer!, infoReserveService!.hoy!,
          infoReserveService!.manana!);
    } else {
      _openPopup(context, 0, 0, 0);
    }
  }

  Color colores = reserveColors.red;
  IconData icon = Icons.visibility_off;
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);

    return isOffline
        ? verifyConnection(context)
        : PopScope(
            // ignore: missing_return
            onPopInvoked: (_) async {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => MainScreen()));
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
                  leading: new IconButton(
                    icon: new Icon(Icons.arrow_back),
                    onPressed: () => Navigator.push(context,
                        MaterialPageRoute(builder: (context) => MainScreen())),
                  ),
                ),
              ),
              backgroundColor: reserveColors.fontGray,
              floatingActionButton: FloatingActionButton.extended(
                backgroundColor: reserveColors.buttonBlueClare,
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => AddServicioScreen()));
                },
                label: Text(
                  "Nuevo",
                  style: theme.textTheme.titleMedium!.copyWith(
                    color: RoamAppColors.white,
                  ),
                ),
                icon: Icon(
                  Icons.add,
                  color: RoamAppColors.white,
                ),
              ),
              body: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: kSidePadding,
                  vertical: Sizes.PADDING_12,
                ),
                children: [
                  SpaceH20(),
                  SectionHeading(
                    title1: "Mis servicios",
                    hasTitle2: false,
                  ),
                  SpaceH20(),
                  Container(
                      height: assignHeight(context: context, fraction: 0.75),
                      child: Consumer<ServiceUserProvider>(
                          builder: (context, snapshot, child) {
                        if (snapshot.listService == null) {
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
                                    Text("No se encuentran servicios"),
                                  ]));
                        } else {
                          return ListView.builder(
                            shrinkWrap: true,
                            itemCount: snapshot.listService!.length,
                            //snapshot.listNew.length,
                            padding: EdgeInsets.zero,
                            scrollDirection: Axis.vertical,
                            itemBuilder: (context, index) {
                              if (snapshot.listService![index].stateService ==
                                  "A") {
                                colores = reserveColors.green;
                                icon = Icons.visibility_rounded;
                              }
                              return ServiceCard(
                                  title:
                                      snapshot.listService![index].serviceName!,
                                  // subtitle: RoamData.ServiceCardItems[index].subtitle,
                                  content: snapshot
                                      .listService![index].nameServicePersona!,
                                  //   imagePath: RoamData.ServiceCardItems[index].imagePath,
                                  visible: true,
                                  visible2: true,
                                  inconColor: colores,
                                  icons: icon,
                                  rating: snapshot
                                      .listService![index].calification!
                                      .toDouble(),
                                  ontap: () {
                                    loadCalification(snapshot
                                        .listService![index].idService!);
                                    loadinforReservaService(snapshot
                                        .listService![index].idService!);
                                  },
                                  ontap3: () {
                                    seleccion =
                                        listService![index].idServiceType;
                                    idService = listService![index].idService;
                                    _openPopup2(
                                        context,
                                        snapshot
                                            .listService![index].serviceName!,
                                        snapshot
                                            .listService![index].servicePrice!,
                                        snapshot.listService![index]
                                            .serviceDescription!,
                                        snapshot.listService![index].ubication!,
                                        snapshot
                                            .listService![index].timeService!,
                                        snapshot
                                            .listService![index].categoryName!,
                                        listService![index].serviceDomicilio!);
                                  });
                            },
                          );
                        }
                      })),
                ],
              ),
            ));
  }

  _openPopup(context, int ayer, int hoy, int manana) {
    Alert(
        context: context,
        title: "Reservas",
        content: Column(
          children: <Widget>[
            Row(
              children: [
                SpaceW36(),
                Column(children: [
                  SectionHeading(
                    title1: "ayer",
                    hasTitle2: false,
                  ),
                  SmallButtonWidget(
                    btnText: "$ayer",
                    color: reserveColors.buttonBlueClare,
                  ),
                  SpaceH20(),
                ]),
                SpaceW16(),
                Column(children: [
                  SpaceW16(),
                  SectionHeading(
                    title1: "hoy",
                    hasTitle2: false,
                  ),
                  SmallButtonWidget(
                    btnText: "$hoy",
                    color: reserveColors.buttonBlueClare,
                  ),
                  SpaceH20(),
                ]),
                SpaceW16(),
                Column(children: [
                  SectionHeading(
                    title1: "mañana",
                    hasTitle2: false,
                  ),
                  SmallButtonWidget(
                    btnText: "$manana",
                    color: reserveColors.buttonBlueClare,
                  ),
                  SpaceH20(),
                ])
              ],
            ),
            Consumer<ServiceUserProvider>(builder: (context, snapshot, child) {
              if (snapshot.lisCalification == null) {
                return loadData
                    ? Center(
                        child: Container(
                        width: 200,
                        height: 100,
                        child: Column(children: [
                          CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.lightBlue)),
                        ]),
                      ))
                    : Container(
                        width: 300,
                        height: 65,
                        child: Column(children: [
                          Text("No hay calificaciones"),
                        ]));
              } else {
                return Container(
                  height: 370.0, // Change as per your requirement
                  width: 300.0,
                  //height: assignHeight(context: context, fraction: 0.35),
                  child: ListView.separated(
                    scrollDirection: Axis.vertical,
                    itemCount: snapshot.lisCalification!.length,
                    //padding: const EdgeInsets.symmetric(
                    //  horizontal: Sizes.PADDING_10, vertical: Sizes.PADDING_8),

                    padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),

                    itemBuilder: (BuildContext context, int index) {
                      return CalificationCard(
                        title: snapshot.lisCalification![index].comment!,
                        // subtitle: RoamData.ServiceCardItems[index].subtitle,
                        content: snapshot.lisCalification![index].comment!,
                        //   imagePath: RoamData.ServiceCardItems[index].imagePath,
                        rating: snapshot.lisCalification![index].calification!,
                      );
                    },

                    separatorBuilder: (BuildContext context, int index) {
                      return SpaceW4();
                    },
                  ),
                );
              }
            })
          ],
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
                    title: "Seguro que desea eliminar el servicio ?",
                    content: "",
                    positiveBtnText: "Guardar",
                    negativeBtnText: "Cancelar",
                    positiveBtnPressed: () {
                      deleteService(idService!);
                      Navigator.of(context).pop();

                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ServiceScreen()));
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
          )
        ]).show();
  }

  _openPopup2(context, String name, int precio, String description,
      String direction, int duration, String category, String domicilio) {
    timeService = duration;
    seleccionDomicilio = domicilio;
    Alert(
        context: context,
        title: "Editar Servicio",
        content: Form(
            key: _formKey,
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 3, horizontal: 10),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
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
                        initial: name,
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
                        editable: false,
                        tipo: TextInputType.text,
                        initial: description,
                        validation: true),
                    // Padding(
                    //   padding: const EdgeInsets.fromLTRB(0, 20, 20, 8),
                    //   child: Text(
                    //     'Categoria del servicio',
                    //     style: TextStyle(
                    //         color: reserveColors.darkTextBlue,
                    //         fontWeight: FontWeight.w100,
                    //         fontSize: 14),
                    //   ),
                    // ),
                    // Container(
                    //     height: assignHeight(context: context, fraction: 0.125),
                    //     child: Column(
                    //         crossAxisAlignment: CrossAxisAlignment.start,
                    //         children: <Widget>[
                    //           FutureBuilder<List<CategoriaServicioModel>>(
                    //               future: ListarCategoriaServicio.instance
                    //                   .getCategoriaServicioModel(),
                    //               builder: (context, snapshot) {
                    //                 if (snapshot.data == null) {
                    //                   return Container(
                    //                       alignment: Alignment.topCenter,
                    //                       margin: EdgeInsets.all(20),
                    //                       child: LinearProgressIndicator(
                    //                           value: 0.7,
                    //                           backgroundColor:
                    //                               reserveColors.grayborder,
                    //                           color:
                    //                               reserveColors.darkTextBlue));
                    //                 }
                    //                 if (snapshot.data == null) {
                    //                   return Container(
                    //                       alignment: Alignment.topCenter,
                    //                       margin: EdgeInsets.all(20),
                    //                       child: LinearProgressIndicator(
                    //                           value: 0.7,
                    //                           backgroundColor:
                    //                               reserveColors.grayborder,
                    //                           color:
                    //                               reserveColors.darkTextBlue));
                    //                 }
                    //                 return DropdownButtonFormField(
                    //                   decoration: InputDecoration(
                    //                     filled: true,
                    //                     contentPadding: EdgeInsets.fromLTRB(
                    //                         20.0, 10.0, 20.0, 10.0),
                    //                     enabledBorder: OutlineInputBorder(
                    //                         borderRadius:
                    //                             BorderRadius.circular(15.0),
                    //                         borderSide: BorderSide(
                    //                             color: reserveColors.fontGray,
                    //                             width: 3.0)),

                    //                     fillColor: reserveColors.fontGray,
                    //                     //   prefixIcon: Image.asset('images/icon_email.png'),
                    //                     focusedBorder: OutlineInputBorder(
                    //                         borderRadius:
                    //                             BorderRadius.circular(15.0),
                    //                         borderSide: BorderSide(
                    //                             color: reserveColors.fontGray,
                    //                             width: 3.0)),
                    //                     hintText: category,
                    //                   ),
                    //                   value: serviceSeleted,
                    //                   onChanged: (newValue) async {
                    //                     setState(() {
                    //                       visibilityTypeService
                    //                           // ignore: unnecessary_statements
                    //                           ? null
                    //                           : _changed(true, "type");
                    //                       serviceSeleted = newValue;
                    //                       auxCategory = serviceSeleted;
                    //                       print(serviceSeleted);
                    //                       print(visibilityTypeService);
                    //                     });
                    //                   },
                    //                   items: snapshot.data.map((e) {
                    //                     return DropdownMenuItem(
                    //                       child: new Text(e.name),
                    //                       value: e.id,
                    //                       onTap: () {
                    //                         seleccionType = e.name;
                    //                       },
                    //                     );
                    //                   }).toList(),
                    //                 );
                    //               }),
                    //         ])),
                    // visibilityTypeService
                    //     ? Container(
                    //         child: Column(
                    //           crossAxisAlignment: CrossAxisAlignment.start,
                    //           children: <Widget>[
                    //             FutureBuilder<List<TypeService>>(
                    //                 future: ListarTipoServicioService.instance
                    //                     .getTipoServicio(serviceSeleted),
                    //                 builder: (context, snapshot) {
                    //                   print("ENtra");
                    //                   seleccion = null;

                    //                   if (snapshot.data == null) {
                    //                     return Container(
                    //                         alignment: Alignment.topCenter,
                    //                         margin: EdgeInsets.all(20),
                    //                         child: LinearProgressIndicator(
                    //                             value: 0.7,
                    //                             backgroundColor:
                    //                                 reserveColors.grayborder,
                    //                             color: reserveColors
                    //                                 .darkTextBlue));
                    //                   }
                    //                   if (auxCategory == null) {
                    //                     return Container(
                    //                         alignment: Alignment.topCenter,
                    //                         margin: EdgeInsets.all(10),
                    //                         child: Row(
                    //                           children: [
                    //                             Icon(
                    //                               Icons.done,
                    //                               color: reserveColors.green,
                    //                             ),
                    //                             SpaceW12(),
                    //                             Text("$seleccionType"),
                    //                           ],
                    //                         ));
                    //                   }
                    //                   print(auxCategory);
                    //                   print(snapshot.data);
                    //                   print(serviceSeleted);

                    //                   // return Text("$seleccion");
                    //                   return DropdownButtonFormField(
                    //                     validator: (value) {
                    //                       if (value == null) {
                    //                         return 'Por favor seleccine el tipo de servicio';
                    //                       }
                    //                       return null;
                    //                     },
                    //                     decoration: InputDecoration(
                    //                       filled: true,
                    //                       contentPadding: EdgeInsets.fromLTRB(
                    //                           20.0, 10.0, 20.0, 10.0),
                    //                       enabledBorder: OutlineInputBorder(
                    //                           borderRadius:
                    //                               BorderRadius.circular(15.0),
                    //                           borderSide: BorderSide(
                    //                               color: reserveColors.fontGray,
                    //                               width: 3.0)),

                    //                       fillColor: reserveColors.fontGray,
                    //                       //   prefixIcon: Image.asset('images/icon_email.png'),
                    //                       focusedBorder: OutlineInputBorder(
                    //                           borderRadius:
                    //                               BorderRadius.circular(15.0),
                    //                           borderSide: BorderSide(
                    //                               color: reserveColors.fontGray,
                    //                               width: 3.0)),
                    //                       hintText: 'Tipo de Servicio ',
                    //                     ),
                    //                     value: seleccion,
                    //                     onChanged: (newValue) async {
                    //                       setState(() {
                    //                         seleccion = newValue;
                    //                         auxCategory = null;
                    //                         serviceSeleted = null;
                    //                       });
                    //                     },
                    //                     items: snapshot.data.map((e) {
                    //                       return DropdownMenuItem(
                    //                         child: new Text(e.name),
                    //                         value: e.id,
                    //                         onTap: () {
                    //                           seleccionType = e.name;
                    //                         },
                    //                       );
                    //                     }).toList(),
                    //                   );
                    //                 }),
                    //           ],
                    //         ),
                    //       )
                    //     : new Container(),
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
                        initial: "$precio",
                        controler: _controllers[2],
                        editable: false,
                        tipo: TextInputType.phone,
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
                        editable: false,
                        tipo: TextInputType.text,
                        initial: direction,
                        validation: true),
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
                    DropdownButtonFormField<String>(
                      validator: (value) {
                        if (value == null) {
                          return 'Por favor seleccione una opción';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "$domicilio",
                        filled: true,
                        contentPadding:
                            EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0),
                            borderSide: BorderSide(
                                color: reserveColors.fontGray, width: 3.0)),

                        fillColor: reserveColors.fontGray,
                        //   prefixIcon: Image.asset('images/icon_email.png'),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0),
                            borderSide: BorderSide(
                                color: reserveColors.fontGray, width: 3.0)),
                      ),
                      value: seleccionDomicilio,
                      items: ["si", "no"]
                          .map((label) => DropdownMenuItem(
                                child: Text(label.toString()),
                                value: label,
                              ))
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          seleccionDomicilio = value;
                        });
                      },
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
                    DropdownButtonFormField<int>(
                      validator: (value) {
                        if (value == null) {
                          return 'Por favor seleccione una opción';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "$duration",
                        filled: true,
                        contentPadding:
                            EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0),
                            borderSide: BorderSide(
                                color: reserveColors.fontGray, width: 3.0)),

                        fillColor: reserveColors.fontGray,
                        //   prefixIcon: Image.asset('images/icon_email.png'),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0),
                            borderSide: BorderSide(
                                color: reserveColors.fontGray, width: 3.0)),
                      ),
                      value: timeService,
                      items: [30, 60, 90, 120]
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

                    SpaceH12(),
                  ]),
            )),
        buttons: [
          DialogButton(
            color: reserveColors.darkTextBlue,
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                setState(() {
                  load = true;
                });
                setUserUpdate();
              } else {
                Utilities.showAlertToast(context, reserveColors.red, 5);
              }
            },
            child: Text(
              "Actualizar",
              style: TextStyle(color: reserveColors.withe, fontSize: 20),
            ),
          )
        ]).show();
  }
}
