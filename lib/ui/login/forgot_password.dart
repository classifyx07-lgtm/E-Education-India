import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import 'package:rainboweduzone/network/model/commonmodel/CommonModel.dart';
import 'package:rainboweduzone/ui/login/loginpage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../common/app_colors.dart';
import '../../common/custom_text.dart';
import '../../common/custom_ui.dart';
import '../../network/Apis.dart';
import '../../network/Constants.dart';
import '../../styles/design.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  TextEditingController phonePasswordController = TextEditingController();
  bool loading = false;
  var message = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: colorBg,
        appBar:
            DesignConfig.appBar2(context, double.infinity, "Forgot Password"),
        body: SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: Image.asset(
                        DesignConfig.setPngPath("change_password"),
                        width: 200,
                      ),
                    ),
                    CustomText(
                      text: 'Mobile. No Or Email Id',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customerEditBox(
                        'labelText',
                        phonePasswordController,
                        TextInputType.text,
                        false,
                        TextInputAction.done),
                    DesignConfig.space(h: 10),
                    loading
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : Center(
                            child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: CustomUi.primaryButton('Submit', () {
                              /// validation
                              setState(() {
                                loading = true;
                                message = "";
                                validation();
                              });
                            }, 10, primaryColor, whiteColor, 16.px,
                                FontWeight.w600),
                          )),
                    DesignConfig.space(h: 20),
                    Center(
                      child: CustomText(
                        text: message.toString(),
                        fontWeight: FontWeight.w500,
                        fontSize: 14.px,
                        color: redLiteColor,
                      ),
                    ),
                  ],
                ),
              ),
            )
          ]),
        ));
  }

  void validation() {
    if (phonePasswordController.text.isEmpty) {
      DesignConfig.toast("Please enter email or phone number");
    } else {
      forgotPasswordApi();
    }
  }

  void forgotPasswordApi() async {
    Map<String, dynamic> map = {
      "mobile_or_email": phonePasswordController.text.toString(),
    };
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
    final response = await Apis.postWithoutTokenFormData(
        Constants.resetPasswordUrl, fields, context);
    var res = CommonModel.fromJson(response);
    if (res.status == true) {
      //await PrefManager.setUserDataLogin(res);
      setState(() {
        loading = false;
        QuickAlert.show(
            context: context,
            type: QuickAlertType.success,
            text: res.message.toString(),
            confirmBtnText: "Ok",
            barrierDismissible: false,
            onConfirmBtnTap: () {
              Get.offAll(LoginPage());
            });
        // Navigator.pop(context);
      });
    } else {
      setState(() {
        loading = false;
        //DesignConfig.toast(res.message.toString());
        QuickAlert.show(
            context: context,
            type: QuickAlertType.success,
            text: res.message.toString(),
            confirmBtnText: "Ok",
            barrierDismissible: false,
            onConfirmBtnTap: () {
              Get.offAll(LoginPage());
            });
      });

      // Handle error
    }
  }
}
