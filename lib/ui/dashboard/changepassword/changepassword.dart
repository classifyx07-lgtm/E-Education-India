import 'package:flutter/material.dart';
import 'package:rainboweduzone/network/model/login/loginmodel.dart';
import 'package:rainboweduzone/ui/login/loginpage.dart';
import 'package:page_transition/page_transition.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/app_colors.dart';
import '../../../common/custom_text.dart';
import '../../../common/custom_ui.dart';
import '../../../common/prefmanager.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/update_password/update_password_model.dart';
import '../../../styles/design.dart';
import '../dashboard.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  TextEditingController currentPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: colorBg,
        appBar: DesignConfig.appBar2(context, double.infinity,"Change Password"),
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
                      text: 'Current Password',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customerEditBox(
                        'labelText',
                        currentPasswordController,
                        TextInputType.text,
                        false,
                        TextInputAction.next),
                    DesignConfig.space(h: 15),
                    CustomText(
                      text: 'New Password',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customerEditBox('labelText', newPasswordController,
                        TextInputType.text, false, TextInputAction.next),
                    DesignConfig.space(h: 15),
                    CustomText(
                      text: 'Confirm Password',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customerEditBox(
                        'labelText',
                        confirmPasswordController,
                        TextInputType.text,
                        false,
                        TextInputAction.next),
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
                              validation();
                            }, 10, primaryColor, whiteColor, 16.px,
                                FontWeight.w600),
                          )),
                  ],
                ),
              ),
            )
          ]),
        ));
  }

  void validation() {
    if (currentPasswordController.text.isEmpty) {
      DesignConfig.toast("Please enter current password");
    } else if (newPasswordController.text.isEmpty) {
      DesignConfig.toast("Please enter new password");
    } else if (confirmPasswordController.text.isEmpty) {
      DesignConfig.toast("Please enter confirm password");
    } else if (currentPasswordController.text.trim() ==
        newPasswordController.text.trim()) {
      DesignConfig.toast(
          "Current password and new password should not be same");
    } else if (newPasswordController.text.trim() !=
        confirmPasswordController.text.trim()) {
      DesignConfig.toast(
          "New password and Confirm password should be same");
    } else {
      updatePasswordApi();
    }
  }

  void updatePasswordApi() async {
    var pref = await SharedPreferences.getInstance();
    setState(() {
      loading = true;
    });
    Map<String, dynamic> map = {
      "password": confirmPasswordController.text.toString(),
    };
    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
    final response =
        await Apis.postWithToken(Constants.updatePasswordUrl, fields, context);
    //print"response====>" + response.toString());
    var res = UpdatePassword.fromJson(response);
    if (res.status == true) {
      //await PrefManager.setUserDataLogin(res);
      setState(() {
        loading = false;
        DesignConfig.toast(res.message.toString());
        pref.setString("token", res.token.toString());
        Navigator.of(context).pushReplacement(PageTransition(
            child: LoginPage(
                /*totalChild: totalChild,
              studentId: studentId,*/
                ),
            type: PageTransitionType.rightToLeft,
            duration: Duration(seconds: 1)));
      });
    } else {
      setState(() {
        loading = false;
        DesignConfig.toast(res.message.toString());
      });

      // Handle error
    }
  }
}
