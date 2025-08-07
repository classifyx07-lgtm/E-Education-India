import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rainboweduzone/common/routes.dart';
import 'package:rainboweduzone/network/model/walletrecoedmodel/wallet_record_model.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/app_colors.dart';
import '../../../common/custom_text.dart';
import '../../../common/custom_ui.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/getstudentmodel/GetStudentDataModel.dart';
import '../../../styles/design.dart';
import '../dashboard.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  bool loading = true;
  bool? status;
  var walletAmount = "";
  TextEditingController amountController = TextEditingController();
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  List<WalletRecordList> coursesList = [];

  void getStudentDataApi() async {
    Map<String, dynamic> map = {};
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
    final response = await Apis.postWithToken(
        Constants.getStudentDetailsUrl, fields, context);
    var res = GetStudentDataModel.fromJson(response);
    if (res.status == true) {
      //await PrefManager.setUserDataLogin(res);
      setState(() {
        loading = false;
        walletAmount = res.student!.wallet.toString();
      });
    } else {
      setState(() {
        loading = false;
        //DesignConfig.toast("Som");
      });

      // Handle error
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: colorBg,
        appBar: AppBar(
          //DesignConfig.appBar(context, double.infinity, "Wallet"),
          leadingWidth: 40,
          leading: InkWell(
              onTap: () {
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (_) => Dashboard()));
              },
              child: Padding(
                padding: const EdgeInsets.only(left: 16),
                child: SvgPicture.asset(
                  DesignConfig.setSvgPath('back_arrow'),
                  width: 10,
                  height: 30,
                  color: whiteColor,
                  //fit: BoxFit.scaleDown,
                ),
              )),
          backgroundColor: primaryColor,
          //shadowColor: Theme.of(context).colorScheme.onBackground,
          elevation: 0.5,
          centerTitle: Platform.isIOS ? true : false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                  text: "Wallet",
                  // color: Theme.of(context).colorScheme.onSecondary,
                  fontSize: 15.71.px,
                  color: whiteColor,
                  fontWeight: FontWeight.w500),
              Card(
                color: whiteColor,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Row(
                    children: [
                      CustomText(
                          text: "₹$walletAmount/-",
                          // color: Theme.of(context).colorScheme.onSecondary,
                          fontSize: 14.px,
                          fontWeight: FontWeight.w500),
                      IconButton.outlined(
                          onPressed: () {
                            //_shareVideo(coursesList[index].courseUrl);
                            Navigator.pushNamed(
                                context, Routes.withdrawalRequestScreen);
                          },
                          icon: Icon(Icons.wallet, color: blackColor)),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        body: Scaffold(
            body: SmartRefresher(
          controller: _refreshController,
          enablePullDown: true,
          enablePullUp: false,
          header: const WaterDropHeader(),
          onRefresh: _onRefresh,
          onLoading: _onLoading,
          child: (loading)
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(5),
                  child: Column(
                    children: [
                      coursesList.isEmpty || status == false
                          ? Center(
                              child: Column(
                                children: [
                                  Lottie.asset(
                                      "assets/lottie/no_data_found.json",
                                      height: 100,
                                      width: 100),
                                  CustomText(
                                      text: "No Data Found",
                                      fontSize: 12.px,
                                      color: blackColor,
                                      fontWeight: FontWeight.w400),
                                ],
                              ),
                            )
                          : walletList(),
                    ],
                  )),
        )));
  }

  void _onRefresh() async {
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use refreshFailed()
    getStudentDataApi();
    referAndEarnApi();
    _refreshController.refreshCompleted();
  }

  ScrollController? _scrollController;

  void _onLoading() async {
    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  @override
  void initState() {
    getStudentDataApi();
    referAndEarnApi();
    super.initState();
  }

  void referAndEarnApi() async {
    Map<String, dynamic> map = {
      "": "",
    };

    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
    final response =
        await Apis.postWithToken(Constants.walletRecordUrl, fields, context);
    var data = WalletRecordsModel.fromJson(response);
    //print("response====>" + response.toString());
    if (response != null) {
      setState(() {
        status = data.status;
      });
      if (data.status == true) {
        setState(() {
          loading = false;

          coursesList = data.data!;
        });
      } else {
        loading = false;
      }
    } else {
      // Handle error
      loading = false;
    }
  }

  Widget walletList() {
    return SizedBox(
      child: ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        controller: _scrollController,
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: coursesList.length,
        itemBuilder: (context, index1) {
          return Stack(
            children: [
              Card(
                elevation: 5,
                color: whiteColor,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        DesignConfig.setPngPath("wallet_image"),
                        height: 50,
                        width: 50,
                      ),
                      DesignConfig.space(w: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: "Name: ${coursesList[index1].name}",
                              color: blackColor,
                              fontSize: 14.px,
                              fontWeight: FontWeight.w500,
                            ),
                            CustomText(
                              text:
                                  "Enrollment No: ${coursesList[index1].enrollmentNo}",
                              color: blackColor,
                              fontSize: 14.px,
                              fontWeight: FontWeight.w500,
                            ),
                            CustomText(
                              text:
                                  "Amount: ${coursesList[index1].purchaseAmount}/-",
                              color: blackColor,
                              fontSize: 14.px,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              getCornerBanner(index1)
            ],
          );
        },
      ),
    );
  }

  Widget getCornerBanner(int index1) {
    return Positioned(
      top: 5,
      //left: 0,
      right: 5,
      child: RotationTransition(
        turns: AlwaysStoppedAnimation(360 / 360),
        child: Container(
          width: 70,
          height: 20,
          padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
          decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.only(topRight: Radius.circular(10))),
          child: Center(
              child: Text(
            coursesList[index1].type == "referral" ? "REFERRAL" : "CASHBACK",
            style: TextStyle(fontSize: 10, color: whiteColor),
          )),
        ),
      ),
    );
  }

  void _showWithdrawalDialog() {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return AlertDialog(
              backgroundColor: colorBg,
              title: Center(
                child: CustomText(
                  text: 'Withdrawal Request',
                  fontWeight: FontWeight.w600,
                  fontSize: 18.px,
                  color: blackColor,
                ),
              ),
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomText(
                    text: 'Enter Amount',
                    fontWeight: FontWeight.w500,
                    fontSize: 14.px,
                    color: blackColor,
                  ),
                  DesignConfig.space(h: 10),
                  CustomUi.customerEditBox('labelText', amountController,
                      TextInputType.number, false, TextInputAction.done),
                ],
              ),
              actions: [
                Center(
                    child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      CustomUi.primaryButton('Request Submit', () {
                        //addFeedbacksApi
                        if (amountController.text.isEmpty) {
                          DesignConfig.toast("Please enter amount");
                        } else {
                          //Navigator.of(context).pop();
                          referAndEarnApi();
                        }
                      }, 10, colorGreen, whiteColor, 14.px, FontWeight.w500),
                    ],
                  ),
                )),
              ],
            );
          },
        );
      },
    );
  }
}
