import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:instant_service/presentacion/login/login.dart';
import 'package:instant_service/presentacion/news/news_screen.dart';
import 'package:instant_service/presentacion/notifications/notifications_screen.dart';
import 'package:instant_service/presentacion/planes/planes_screen.dart';
import 'package:instant_service/presentacion/profile/profile.dart';
import 'package:instant_service/presentacion/reserve/reserveScreen.dart';
import 'package:instant_service/presentacion/services/service_screen.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/appbar.dart';
import 'package:instant_service/presentacion/widgets/icon_badge.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:provider/provider.dart';

import 'initialHome.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late PageController _pageController;
  int _page = 0;
  late bool isPressed;
  bool notifications = false;

  static List<Widget> _pages = <Widget>[
    InitialScreen(),
    ReserveScreen(),
    NotificacionesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    Provider.of<Session>(context, listen: false).getSession();
    var providerSession = Provider.of<Session>(context, listen: false);
    providerSession.getNotificacion();
    if (providerSession.notifications != 0) {
      notifications = true;
    } else
      notifications = false;

    return PopScope(
      onPopInvoked: (_) async {
        exit(0);
      },
      child: Scaffold(
        backgroundColor: reserveColors.fontGray,
        body: PageView(
          physics: NeverScrollableScrollPhysics(),
          controller: _pageController,
          onPageChanged: onPageChanged,
          children: List.generate(3, (index) => _pages.elementAt(index)),
        ),
        appBar: MyCustomAppBar(
          height: kToolbarHeight * 2.3,
          appBar: AppBar(
            backgroundColor: reserveColors.blackSlidebar,
            automaticallyImplyLeading: false,
            title: Text("Instant Services "),
          ),
          bottomWidget: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
                color: reserveColors.blackSlidebar,
                border: Border(bottom: BorderSide.none)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                SizedBox(width: 0),
                barIcon(icon: FeatherIcons.calendar, page: 1),
                barIcon(icon: FeatherIcons.home, page: 0),
                barIcon(
                    icon: Icons.notifications_rounded,
                    page: 2,
                    badge: notifications),
                SizedBox(width: 30),
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.miniEndTop,
        floatingActionButton: SpeedDial(
          animatedIcon: AnimatedIcons.menu_close,
          direction: SpeedDialDirection.down,
          animatedIconTheme: IconThemeData(size: 22),
          backgroundColor: reserveColors.withe,
          visible: true,
          curve: Curves.bounceIn,
          children: [
            // FAB 1
            SpeedDialChild(
                child: Icon(FeatherIcons.users, color: reserveColors.withe),
                backgroundColor: reserveColors.blackSlidebar,
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => ProfileScreen()));
                },
                label: 'Perfil',
                labelStyle: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontSize: 16.0),
                labelBackgroundColor: reserveColors.blackSlidebar),
            SpeedDialChild(
                child: Icon(FeatherIcons.server, color: reserveColors.withe),
                backgroundColor: reserveColors.blackSlidebar,
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => ServiceScreen()));
                },
                label: 'Servicios',
                labelStyle: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontSize: 16.0),
                labelBackgroundColor: reserveColors.blackSlidebar),
            SpeedDialChild(
                child: Icon(
                  FeatherIcons.book,
                  color: reserveColors.withe,
                ),
                backgroundColor: reserveColors.blackSlidebar,
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => PlanScreen()));
                },
                label: 'Planes',
                labelStyle: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontSize: 16.0),
                labelBackgroundColor: reserveColors.blackSlidebar),
            SpeedDialChild(
                child: Icon(Icons.newspaper, color: reserveColors.withe),
                backgroundColor: reserveColors.blackSlidebar,
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => NewsScreen()));
                },
                label: 'Noticias',
                labelStyle: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontSize: 16.0),
                labelBackgroundColor: reserveColors.blackSlidebar),

            // FAB 2
            SpeedDialChild(
                child: Icon(Icons.exit_to_app, color: reserveColors.withe),
                backgroundColor: reserveColors.blackSlidebar,
                onTap: () {
                  Provider.of<Session>(context, listen: false).logoutSession();
                  Navigator.of(context, rootNavigator: false)
                      .pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => Login()),
                          (route) => false);
                },
                label: 'Salir',
                labelStyle: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontSize: 16.0),
                labelBackgroundColor: reserveColors.blackSlidebar)
          ],
        ),
      ),
    );
  }

  void navigationTapped(int page) {
    _pageController.jumpToPage(page);
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    super.dispose();
    _pageController.dispose();
  }

  void onPageChanged(int page) {
    setState(() {
      this._page = page;
      isPressed = true;
    });
  }

  Widget barIcon(
      {IconData icon = Icons.home, int page = 0, bool badge = false}) {
    return IconButton(
      icon: badge ? IconBadge(icon: icon, size: 23.0) : Icon(icon, size: 23.0),
      color:
          _page == page ? reserveColors.buttonBlueMedium : reserveColors.withe,
      onPressed: () => _pageController.jumpToPage(page),
    );
  }
}
