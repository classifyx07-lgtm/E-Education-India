import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/commonpages/CommonPagesModel.dart';
import '../../../styles/design.dart';

class PrivacyPolicyScreen extends StatefulWidget {

  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  late WebViewController controller;
  bool loading = true;
  List<CommonPagesData>? dataPages = [];

  @override
  void initState() {
    super.initState();
    privacyPolicyAPi();
  }

  void privacyPolicyAPi() async {
    Map<String, dynamic> map = {};
    final response = await Apis.getNoHeader(Constants.privacyUrl, map, context);
    var data = CommonPagesModel.fromJson(response);
    if (data.status == true) {
      setState(() {
        loading = false;
        dataPages = data.data;
        var casd= dataPages?.first.html.toString();
        print("asddsdsadsada---??>>>>>e3333>   "+casd!);
      });
    } else {
      setState(() {
        loading = false;
        var casd= dataPages?.first.html.toString();
        print("asddsdsadsada---??>>>>>>   "+casd!);

      });

      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    // Retrieve arguments passed from HomeScreen
    return Scaffold(
        appBar: DesignConfig.appBar2(context, double.infinity, "Privacy Policy"),
        body: (loading)
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Html(
                  data: dataPages?.first.html.toString(),
                ),
              )
        //WebViewWidget(controller: controller),
        );
  }
}
