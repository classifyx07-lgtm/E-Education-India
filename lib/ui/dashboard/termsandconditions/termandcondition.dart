import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/commonpages/CommonPagesModel.dart';
import '../../../styles/design.dart';

class TermsAndConditionScreen extends StatefulWidget {
  final String type;
  final String url;

  const TermsAndConditionScreen(
      {super.key, required this.type, required this.url});

  @override
  State<TermsAndConditionScreen> createState() =>
      _TermsAndConditionScreenState();
}

class _TermsAndConditionScreenState extends State<TermsAndConditionScreen> {
  late WebViewController controller;
  bool loading = true;
  List<CommonPagesData>? dataPages = [];
  var tandc = "";

  @override
  void initState() {
    super.initState();
    privacyPolicyApi();
  }

  void privacyPolicyApi() async {
    Map<String, dynamic> map = {};
    final response = await Apis.getNoHeader(Constants.tandCUrl, map, context);

    var data = CommonPagesModel.fromJson(response);

    setState(() {
      loading = false; // Hide loading indicator

      if (data.status == true && data.data != null && data.data!.isNotEmpty) {
        dataPages = data.data;
      } else {
        dataPages = []; // Ensure it's not null
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    // Retrieve arguments passed from HomeScreen
    return Scaffold(
      appBar: DesignConfig.appBar2(context, double.infinity, widget.type),
      body: (loading)
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Html(
                data: dataPages!.first.html.toString(),
              ),
            ),
    );
  }
}
