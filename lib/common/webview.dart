import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebView extends StatefulWidget {
  final String type;
  final String url;

  const WebView({super.key, required this.type, required this.url});

  @override
  State<WebView> createState() => _WebViewState();
}

class _WebViewState extends State<WebView> {
  late WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          /*onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onHttpError: (HttpResponseError error) {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith(widget.url)) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },*/
        ),
      )
      ..loadRequest(Uri.parse(widget.type == "Privacy Policy"
          ? widget.url
          : widget.type == "Terms and Conditions"
              ? widget.url
              : ""));
  }

  @override
  Widget build(BuildContext context) {
    // Retrieve arguments passed from HomeScreen
    return Scaffold(
      //appBar: DesignConfig.appBar2(context, double.infinity, "Student Report"),
      body: WebViewWidget(controller: controller),
    );
  }
}
