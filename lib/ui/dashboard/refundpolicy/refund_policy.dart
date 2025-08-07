import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/commonpages/CommonPagesModel.dart';
import '../../../styles/design.dart';

class RefundPolicyScreen extends StatefulWidget {
  final String type;
  final String url;

  const RefundPolicyScreen({super.key, required this.type, required this.url});

  @override
  State<RefundPolicyScreen> createState() => _RefundPolicyScreenState();
}

class _RefundPolicyScreenState extends State<RefundPolicyScreen> {
  bool loading = true;
  List<CommonPagesData>? dataPages = [];
  late WebViewController controller;

  @override
  void initState() {
    super.initState();
    privacyPolicyAPi();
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
      ..loadRequest(Uri.parse(widget.url));
  }

  void privacyPolicyAPi() async {
    Map<String, dynamic> map = {};
    final response = await Apis.get(Constants.refundUrl, map, context);
    var data = CommonPagesModel.fromJson(response);
    if (data.status == true) {
      setState(() {
        loading = false;
        dataPages = data.data;
      });
    } else {
      setState(() {
        loading = false;
      });

      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    // Retrieve arguments passed from HomeScreen
    return Scaffold(
      appBar: DesignConfig.appBar2(context, double.infinity,widget.type),
      body:(loading)
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        child: Html(
          data: dataPages!.first.html.toString(),
        ),
      ),
    );
  }
}
