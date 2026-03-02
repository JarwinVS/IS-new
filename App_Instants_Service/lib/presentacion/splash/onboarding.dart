import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/login/login.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/adaptive.dart';
import 'package:instant_service/util/values.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';

class OnBoardingScreen extends StatefulWidget {
  @override
  _OnBoardingScreenState createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  CarouselController _carouselController = CarouselController();
  PageController _pageController = PageController(
    initialPage: 0,
    keepPage: true,
  );

  int currentPage = 0;
  int itemLength = 3;
  int currentIndexPage = 0;
  int? pageLength;

  @override
  void initState() {
    super.initState();
    pageLength = itemLength;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: reserveColors.fontGray,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: assignHeight(context: context, fraction: 0.8),
              child: CarouselSlider(
                options: CarouselOptions(
                  height: assignHeight(context: context, fraction: 0.6),
                  autoPlay: false,
                  aspectRatio: 1.0,
                  viewportFraction: 0.75,
                  enableInfiniteScroll: false,
                  enlargeCenterPage: true,
                  onPageChanged: (int index, CarouselPageChangedReason reason) {
                    setState(() => currentIndexPage = index);
                  },
                ),
                carouselController: _carouselController,
                items: _buildCarouselItems(3),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: changePage,
                  child: Container(
                    child: TextButton(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Login()));
                        },
                        child: Text(
                          'Saltar ',
                          style: TextStyle(
                            color: reserveColors.blackSlidebar,
                            fontSize: 14,
                          ),
                        )),
                  ),
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DotsIndicator(
                  dotsCount: pageLength!,
                  position: currentIndexPage,
                  decorator: DotsDecorator(
                      color: reserveColors.withe,
                      activeColor: reserveColors.buttonBlueClare),
                ),
              ],
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _carouselItem(
      String imagen, String contenido, double large, double ancho) {
    ThemeData theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.all(
          const Radius.circular(Sizes.RADIUS_80),
        ),
      ),
      child: Column(
        children: [
          Spacer(),
          SpaceH36(),
          Image.asset(
            imagen,
            height: assignHeight(context: context, fraction: large),
            width: assignHeight(context: context, fraction: ancho),
            fit: BoxFit.cover,
          ),
          SpaceH36(),
          Text(
            "Instant Services",
            style: theme.textTheme.titleSmall,
          ),
          SpaceH12(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Sizes.PADDING_20),
            child: Text(
              contenido,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium!.copyWith(
                color: AppColors.blackShade6,
              ),
            ),
          ),
          Spacer(),
        ],
      ),
    );
  }

  List<Widget> _buildCarouselItems(int itemsLength) {
    List<Widget> items = [];

    items.add(_carouselItem(
        RoamImagePath.INSTAD_LOGO,
        "Uitiliza esta herramienta para vender, administrar y darle publicidad a tus servicios",
        0.25,
        0.25));
    items.add(_carouselItem(
        RoamImagePath.Splash2,
        "Organiza tu horario de reservas, agenda para ti y tus amigos y conoce los mejores servicios",
        0.25,
        0.25));
    items.add(_carouselItem(
        RoamImagePath.Splash3, "No busques mas, aqui esta ! ..", 0.25, 0.33));

    return items;
  }

  // ignore: unused_element
  void _slideForward() {
    if (currentIndexPage < pageLength! - 1) {
      setState(() {
        currentIndexPage += 1;
      });
      movePageViewer(currentIndexPage.toDouble());
    }
  }

  setCurrentPage(int value) {
    currentPage = value;
    setState(() {});
  }

  void changePage() {
    if (currentPage >= 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => Login(),
        ),
      );
    } else {
      _pageController.animateToPage(
        currentPage + 2,
        duration: Duration(milliseconds: 100),
        curve: Curves.linear,
      );
    }
  }

  void movePageViewer(double position) {
    _carouselController.animateToPage(
      position.toInt(),
      duration: Duration(milliseconds: 400),
      curve: Curves.ease,
    );
  }
}
