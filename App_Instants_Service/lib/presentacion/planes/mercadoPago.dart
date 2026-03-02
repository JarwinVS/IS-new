import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/planes/planes_screen.dart';
import 'package:instant_service/presentacion/widgets/appbar.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

class WebViewApp extends StatefulWidget {
  final int idPlan;
  final String token;
  WebViewApp(this.idPlan, this.token);

  @override
  State<WebViewApp> createState() => _WebViewAppState();
}

class _WebViewAppState extends State<WebViewApp> {
  final _key = UniqueKey();
  late WebViewController controller;

  @override
  void initState() {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..loadRequest(
        Uri.parse(
          'https://payments.instantservices.com.co/${widget.token}/${widget.idPlan}',
        ),
      );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
//${widget.idPlan}

    return Scaffold(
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
            onPressed: () => Navigator.push(
                context, MaterialPageRoute(builder: (context) => PlanScreen())),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: WebViewWidget(
              key: _key,
              controller: controller,
            ),
          )
        ],
      ),
    );
  }
}
