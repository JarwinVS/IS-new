import 'package:bubble_tab_indicator/bubble_tab_indicator.dart';
import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/home/main_screen.dart';
import 'package:instant_service/presentacion/planes/mercadoPago.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/appbar.dart';
import 'dart:async';

import 'package:instant_service/presentacion/widgets/plansCards.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/presentacion/widgets/adaptive.dart';
import 'package:instant_service/presentacion/widgets/verifyConnection.dart';
import 'package:instant_service/src/models/planModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/providers/planProvider.dart';
import 'package:instant_service/util/values.dart';
import 'package:provider/provider.dart';

import 'package:flutter/services.dart';
import 'package:connectivity/connectivity.dart';
import 'misPlanes_screen.dart';

class PlanScreen extends StatefulWidget {
  @override
  _PlanScreenState createState() => _PlanScreenState();
}

class _PlanScreenState extends State<PlanScreen> {
  List<PlanModel>? listPlan;
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  bool isOffline = false;
  Session session = new Session();
  String token = "";

  List<Color> colores = [
    reserveColors.orange,
    reserveColors.buttonBlueClare,
    reserveColors.red
  ];

  @override
  void initState() {
    initConnectivity();
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
    getListCategory();

    super.initState();
  }

  Future loadPlan() async {
    await Provider.of<PlanProvider>(context, listen: false).getListPlan();
    listPlan = Provider.of<PlanProvider>(context, listen: false).listPlan;
  }

  Future getListCategory() async {
    // ignore: await_only_futures
    await session.getSession();
    token = session.tokens;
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
        loadPlan();

        break;
      case ConnectivityResult.mobile:
        isOffline = false;
        loadPlan();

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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print(token);
    ThemeData theme = Theme.of(context);
    TextStyle headingStyle = theme.textTheme.titleSmall!.copyWith(
      color: reserveColors.blackSlidebar,
      fontSize: 20,
    );
    TextStyle contentStyle = theme.textTheme.bodyLarge!.copyWith(
      color: reserveColors.blackSlidebar,
      fontSize: 26,
    );
    return isOffline
        ? verifyConnection(context)
        : PopScope(
            // ignore: missing_return
            onPopInvoked: (_) async {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => MainScreen()));
            },
            child: DefaultTabController(
              length: 2,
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
                backgroundColor: reserveColors.withe,
                body: Stack(
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(40, 30, 40, 10),
                      child: Column(
                        children: [
                          SpaceH24(),
                          TabBar(
                            indicatorSize: TabBarIndicatorSize.tab,
                            indicator: BubbleTabIndicator(
                              indicatorHeight: Sizes.HEIGHT_40,
                              indicatorRadius: 10,
                              indicatorColor: reserveColors.grayclare,
                              tabBarIndicatorSize: TabBarIndicatorSize.tab,
                            ),
                            tabs: [
                              Tab(
                                text: 'Planes',
                              ),
                              // Divider(
                              // thickness: 2.5,
                              //),
                              Tab(text: 'Mis pagos'),
                            ],
                            labelColor: reserveColors.grayleter,
                          ),
                          Expanded(
                            child: TabBarView(
                              children: [
                                Consumer<PlanProvider>(
                                    builder: (context, snapshot, child) {
                                  if (snapshot.listPlan == null) {
                                    return Center(
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    Colors.lightBlue)),
                                      ),
                                    );
                                  } else {
                                    return new Container(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 35,
                                      ),
                                      child: ListView.builder(
                                        itemCount: listPlan!.length,
                                        //snapshot.listNew.length,
                                        shrinkWrap: true,

                                        scrollDirection: Axis.vertical,
                                        itemBuilder: (context, index) {
                                          return PostCard(
                                            ontap2: () async {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      WebViewApp(
                                                    snapshot.listPlan![index]
                                                        .idPlan!,
                                                    token,
                                                  ),
                                                ),
                                              );
                                            },
                                            width: assignWidth(
                                                context: context,
                                                fraction: 0.15),
                                            height: assignHeight(
                                                context: context,
                                                fraction: 0.24),
                                            headMainAxisAlignment:
                                                MainAxisAlignment.start,
                                            footerMainAxisAlignment:
                                                MainAxisAlignment.center,

                                            color: colores[index],
                                            // profileImagePath: ImagePath.IDA,
                                            title:
                                                snapshot.listPlan![index].name!,
                                            contentTextAlign: TextAlign.right,
                                            content:
                                                "${snapshot.listPlan![index].duration}",
                                            content2: snapshot
                                                .listPlan![index].price!,

                                            titleStyle: headingStyle,
                                            subtitleStyle: contentStyle,
                                            contentStyle: contentStyle,

                                            iconColor: AppColors.purple50,
                                          );
                                        },
                                      ),
                                    );
                                  }
                                }),
                                MisPlanes(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ));
  }
}
