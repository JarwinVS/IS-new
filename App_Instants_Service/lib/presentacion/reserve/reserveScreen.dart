import 'package:bubble_tab_indicator/bubble_tab_indicator.dart';
import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/reserve/calendarReserve.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/src/models/serviceModel.dart';
import 'package:instant_service/src/providers/servicesProvider.dart';
import 'package:instant_service/util/values.dart';

const double pWidth = 392.7;

class ReserveScreen extends StatefulWidget {
  @override
  ReserveScreenState createState() => ReserveScreenState();
}

class ReserveScreenState extends State<ReserveScreen> {
  // List<ServiceUserModel> listService = List.empty();
  // AnimationController controller;
  @override
  void initState() {
    super.initState();
  }

  int? seleccion2;
  List<ServiceModel> date = <ServiceModel>[];
  final listarServicioprovider = ServiceProvider();
  List<ServiceModel> data = <ServiceModel>[];
  int? idService;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: reserveColors.withe,
        body: Stack(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
              child: Column(
                children: [
                  SpaceH24(),
                  TabBar(
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BubbleTabIndicator(
                      indicatorHeight: Sizes.HEIGHT_40,
                      indicatorRadius: 10,
                      indicatorColor: reserveColors.historias,
                      tabBarIndicatorSize: TabBarIndicatorSize.tab,
                    ),
                    tabs: [
                      Tab(
                        text: 'Mis reservas',
                      ),
                      Tab(text: 'Reservar'),
                    ],
                    labelColor: reserveColors.blackSlidebar,
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        new TableServices(
                          () {},
                          false,
                        ),
                        TableServices(
                          // _showModalBottomSheet(context),
                          () {},
                          true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
