/*import 'dart:convert' show base64Encode, jsonDecode, jsonEncode, utf8;
import 'dart:developer';

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:rainboweduzone/ui/dashboard/dashboard.dart';
import 'package:page_transition/page_transition.dart';
import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/addstudentcourse/add_student_course_model.dart';
import '../../../styles/design.dart';

class PhonepePg {
  int amount;
  String courseId;
  BuildContext context;

  PhonepePg(
      {required this.context, required this.amount, required this.courseId});

  String marchentId = "M22UGWOBDVQUJ";
  String salt = "28cdbdae-db2d-4c6d-b877-cfb8de2021b2";
  int saltIndex = 1;
  String callbackURL = "https://www.webhook.site/callback-url";
  String apiEndPoint = "/pg/v1/pay";
  bool loading = false;

  init() {
    PhonePePaymentSdk.init("PRODUCTION", null, marchentId, true).then((val) {
      print('PhonePe SDK Initialized - $val');
      startTransaction();
    }).catchError((error) {
      print('PhonePe SDK error - $error');
      return <dynamic>{};
    });
  }

  String merchantTransactionId =
      "RAINBOW${DateTime.now().millisecondsSinceEpoch}";

  startTransaction() {
    Map body = {
      "merchantId": marchentId,
      "merchantTransactionId": merchantTransactionId,
      "merchantUserId": "12", // login
      "amount": amount * 100, // paisa
      "callbackUrl": callbackURL,
      "mobileNumber": "9876543210", // login
      "paymentInstrument": {"type": "PAY_PAGE"}
    };
    log(body.toString());
    // base64
    String bodyEncoded = base64Encode(utf8.encode(jsonEncode(body)));
    // checksum =
    // base64Body + apiEndPoint + salt
    var byteCodes = utf8.encode(bodyEncoded + apiEndPoint + salt);
    // sha256
    String checksum = "${sha256.convert(byteCodes)}###$saltIndex";
    PhonePePaymentSdk.startTransaction(bodyEncoded, callbackURL, checksum, "")
        .then((response) {
      log("Payment success ${response}");
      if (response != null) {
        String status = response['status'].toString();
        String error = response['error'].toString();
        String paymentId = response["transactionId"];
        if (status == 'SUCCESS') {
          // "Flow Completed - Status: Success!";
          /// hit add-student-course api
          addStudentCourseApi(status, paymentId);
        } else {
          "Flow Completed - Status: $status and Error: $error";
          Navigator.pop(context);
        }
      } else {
        // "Flow Incomplete";
        Navigator.pop(context);
      }
    }).catchError((error) {
      log("Payment failed ${error}");
    });
  }

  void addStudentCourseApi(
    String status,
    String paymentId,
  ) async {
    var pref = await SharedPreferences.getInstance();
    loading = true;
    Map<String, dynamic> map = {
      "course_id": courseId,
      "payment_id": paymentId,
      "payment_status": status,
      "amount": amount,
    };
    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
    final response = await Apis.postWithToken(
        Constants.addStudentCourseUrl, fields, context);
    //print"response====>" + response.toString());
    var res = AddStudentCourseModel.fromJson(response);
    if (res.status == true) {
      //await PrefManager.setUserDataLogin(res);
      loading = false;
      DesignConfig.toast(res.message.toString());
      Navigator.of(context).pushReplacement(PageTransition(
          child: Dashboard(),
          type: PageTransitionType.rightToLeft,
          duration: Duration(seconds: 1)));
    } else {
      loading = false;
      DesignConfig.toast(res.message.toString());

      // Handle error
    }
  }
}*/
