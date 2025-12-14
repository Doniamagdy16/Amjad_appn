import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewPage extends StatefulWidget {
  @override
  _WebViewPageState createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  late final WebViewController controller;
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url){
            setState(() {
              isLoading=true;
            });

          },
          onPageFinished: (String url){
            setState(() {
              isLoading= false;
            });

          },
          onNavigationRequest: (NavigationRequest request) {
            // Equivalent of shouldOverrideUrlLoading returning false

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse("https://www.amjadmedical.co"));




  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(children:[

          if (isLoading)
            Center(
              child: Container(
                  child: Center(child: CircularProgressIndicator(color: Colors.red,))
                // Image.asset("assets/logo.PNG"),

              ),
            ),
          if(!isLoading)
          WebViewWidget(controller: controller),
        ]),

      ),
    );
  }
}
