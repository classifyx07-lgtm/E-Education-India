import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rainboweduzone/styles/design.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../common/app_colors.dart';
import '../../../common/custom_text.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/supportmodel/support_model.dart';

class QuickContact extends StatefulWidget {
  const QuickContact({super.key});

  @override
  State<QuickContact> createState() => _QuickContactState();
}

class _QuickContactState extends State<QuickContact> {
  bool loading = true;
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  List<SupportList> coursesList = [];
  String email = ""; // Dynamic email ID

  String? encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((MapEntry<String, String> e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  void openEmail(String? email) async {
    try {
      await launchUrl(emailLaunchUri);
    } catch (e) {
      //print'Could not launch $emailLaunchUri: $e');
    }
  }

  Uri get emailLaunchUri {
    return Uri(
      scheme: 'mailto',
      path: email,
      query: encodeQueryParameters(<String, String>{
        'subject': 'Rainboweduzone',
      }),
    );
  }

  void supportApi() async {
    Map<String, dynamic> map = {};
    final response = await Apis.get(Constants.supportUrl, map, context);
    var data = SupportModel.fromJson(response);
    if (data.status == true) {
      setState(() {
        loading = false;
        // Assuming response is a list of items
        coursesList = data.data!;
      });
    } else {
      loading = false;
      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DesignConfig.appBarwithoutback(context, double.infinity, "Help"),
      body: SmartRefresher(
        controller: _refreshController,
        enablePullDown: true,
        enablePullUp: false,
        header: WaterDropHeader(),
        onRefresh: _onRefresh,
        onLoading: _onLoading,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  DesignConfig.space(h: 20),
                  Image.asset(
                    DesignConfig.setPngPath("support_image"),
                    width: 200,
                  ),
                  courseList()
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    supportApi();
    super.initState();
  }

  void _onRefresh() async {
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use refreshFailed()
    supportApi();
    _refreshController.refreshCompleted();
  }

  double _savedScrollPosition = 0.0;

  void _onLoading() async {
    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  static launchCaller(
    var number,
  ) async {
    var url = "tel:${number.toString()}";
    if (await canLaunchUrl(Uri(scheme: 'tel', path: number))) {
      await launch(url);
    } else {
      // throw 'Could not launch $url';
    }
  }

  Widget courseList() {
    return loading
        ? Center(child: CircularProgressIndicator())
        : Card(
            color: whiteColor,
            elevation: 5,
            child: ListView.builder(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                itemCount: coursesList.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.all(5),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "${coursesList[index].title.toString()}: ",
                            color: blackColor,
                            fontSize: 14.px,
                            fontWeight: FontWeight.w500,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: CustomText(
                              text: coursesList[index].value.toString(),
                              color: blackColor,
                              fontSize: 14.px,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          InkWell(
                              onTap: () {
                                email = coursesList[index].value.toString();

                                email = coursesList[index].value.toString();
                                coursesList[index].type == "mobile"
                                    ? launchCaller(coursesList[index].value)
                                    : coursesList[index].type == "whatsapp"
                                        ? openWhatsApp(
                                            coursesList[index].value.toString(),
                                            "Hello!")
                                        : openEmail(email);
                              },
                              child: Image.asset(
                                DesignConfig.setPngPath(
                                    coursesList[index].type == "mobile"
                                        ? "call"
                                        : coursesList[index].type == "whatsapp"
                                            ? "whatsapp"
                                            : coursesList[index].type == "email"
                                                ? "gmail"
                                                : ""),
                                height: 30,
                                width: 30,
                              )),

                          /*IconButton.outlined(
                              onPressed: () {},
                              icon: coursesList[index].type == "mobile"
                                  ? Icon(Icons.call)
                                  : coursesList[index].type == "whatsapp"
                                      ? Icon(Icons.call)
                                      : Icon(
                                          Icons.filter_none,
                                          color: whiteColor,
                                        ))*/
                        ],
                      ),
                    ),
                  );
                }),
          );
  }

  void openWhatsApp(String phone, String message) async {
    final url = "https://wa.me/$phone?text=${Uri.encodeFull(message)}";
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      print("Could not launch WhatsApp");
    }
  }
}
