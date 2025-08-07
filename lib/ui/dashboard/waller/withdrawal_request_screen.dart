import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rainboweduzone/network/model/commonmodel/CommonModel.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/app_colors.dart';
import '../../../common/custom_text.dart';
import '../../../common/custom_ui.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/withdrawallist/WithdrawalRequestListData.dart';
import '../../../styles/design.dart';

class WithdrawalRequestScreen extends StatefulWidget {
  const WithdrawalRequestScreen({super.key});

  @override
  State<WithdrawalRequestScreen> createState() =>
      _WithdrawalRequestScreenState();
}

class _WithdrawalRequestScreenState extends State<WithdrawalRequestScreen> {
  bool loading = true;
  TextEditingController amountController = TextEditingController();
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  List<WithdrawalRequestList> withdrawalList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: colorBg,
        appBar: DesignConfig.appBar2(
            context, double.infinity, "Withdrawal Request"),
        body: Scaffold(
            body: SmartRefresher(
          controller: _refreshController,
          enablePullDown: true,
          enablePullUp: false,
          header: const WaterDropHeader(),
          onRefresh: _onRefresh,
          onLoading: _onLoading,
          child: (loading)
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(5),
                  child: Column(
                    children: [
                      Card(
                        color: primaryColor,
                        margin: EdgeInsets.all(5),
                        elevation: 5,
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            children: [
                              Center(
                                child: CustomText(
                                  text: 'Withdrawal Request',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18.px,
                                  color: whiteColor,
                                ),
                              ),
                              DesignConfig.space(h: 10),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 5),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: 'Enter Amount',
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16.px,
                                      color: whiteColor,
                                    ),
                                    DesignConfig.space(h: 10),
                                    CustomUi.customerEditBox(
                                        'labelText',
                                        amountController,
                                        TextInputType.number,
                                        false,
                                        TextInputAction.done),
                                  ],
                                ),
                              ),
                              DesignConfig.space(h: 15),
                              Center(
                                  child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 50),
                                child: CustomUi.primaryButton('Request Submit',
                                    () {
                                  //addFeedbacksApi
                                  if (amountController.text.isEmpty) {
                                    DesignConfig.toast("Please enter amount");
                                  } else {
                                    //Navigator.of(context).pop();
                                    withdrawalRequestApi();
                                  }
                                }, 10, colorGreen, whiteColor, 14.px,
                                    FontWeight.w500),
                              )),
                            ],
                          ),
                        ),
                      ),
                      DesignConfig.space(h: 15),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: CustomText(
                            text: 'Withdrawal Requests',
                            fontWeight: FontWeight.w500,
                            fontSize: 16.px,
                            linethrough: TextDecoration.underline,
                            color: blackColor,
                          ),
                        ),
                      ),
                      DesignConfig.space(h: 10),
                      withdrawalList.isEmpty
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
    referAndEarnApi();
    super.initState();
  }

  void referAndEarnApi() async {
    Map<String, dynamic> map = {};

    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
    final response = await Apis.postWithToken(
        Constants.withdrawalRequestListUrl, fields, context);
    //print("response====>" + response.toString());
    var data = WithdrawalRequestListData.fromJson(response);
    if (response != null) {
      setState(() {
        loading = false;
        withdrawalList = data.data!;
      });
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
        itemCount: withdrawalList.length,
        itemBuilder: (context, index1) {
          return Card(
            elevation: 5,
            color: whiteColor,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              text:
                                  "Order Id: ${withdrawalList[index1].orderId.toString()}",
                              color: blackColor,
                              fontSize: 14.px,
                              fontWeight: FontWeight.w500,
                            ),
                            CustomText(
                              text:
                                  "Date: ${withdrawalList[index1].date.toString()}",
                              color: blackColor,
                              fontSize: 14.px,
                              fontWeight: FontWeight.w500,
                            ),
                          ],

                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              text:
                                  "Amount: ${withdrawalList[index1].amount.toString()}/-",
                              color: blackColor,
                              fontSize: 14.px,
                              fontWeight: FontWeight.w500,
                            ),
                            CustomText(
                              text:
                                  "Status: ${withdrawalList[index1].status.toString()}",
                              color: blackColor,
                              fontSize: 14.px,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                        CustomText(
                          text:
                              "Reason: ${withdrawalList[index1].reason.toString()}",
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
          );
        },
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

  Future<void> withdrawalRequestApi() async {
    Map<String, dynamic> map = {
      "amount": amountController.text.toString().trim(),
    };

    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
    final response = await Apis.postWithToken(
        Constants.withdrawalRequestUrl, fields, context);
    var data = CommonModel.fromJson(response);
    if (response != null) {
      if (data.status = true) {
        setState(() {
          loading = false;
          DesignConfig.toast(data.message);
        });
      } else {
        setState(() {
          loading = false;
          DesignConfig.toast(data.message);
        });
      }
    } else {
      // Handle error
      setState(() {
        loading = false;
        DesignConfig.toast(data.message);
      });
    }
  }
}
