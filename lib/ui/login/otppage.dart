import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pinput/pinput.dart';
import 'package:rainboweduzone/ui/login/registerpage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../common/app_colors.dart';
import '../../common/custom_text.dart';
import '../../common/custom_ui.dart';
import '../../common/prefmanager.dart';
import '../../network/Apis.dart';
import '../../network/Constants.dart';
import '../../network/model/login/loginmodel.dart';
import '../../network/model/updatefirebasetokenmodel/updatefirebasetokenmodel.dart';
import '../../styles/design.dart';
import '../dashboard/dashboard.dart';

class OTPPage extends StatefulWidget {
  String phoneNumber;
String verificationId;
  String loginType;
  Map? registerdata;
   OTPPage({super.key, required this.phoneNumber,required this.verificationId, required this.loginType,this.registerdata});

  @override
  State<OTPPage> createState() => _OTPPageState();
}

class _OTPPageState extends State<OTPPage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  TextEditingController otpController = TextEditingController();
  var fcmToken = "";
  var studentId = "";
  bool loading = false;
  String verification_Id = "";
  bool isOtpSent = false;
  late Timer _timer;
  int _secondsRemaining = 30;

  int? _resendToken; // Store the resend token

  void hitLoginApi() async {
    Map<String, dynamic> map = {
      //"mobile": userNameController.text.toString(),
      "password": otpController.text.toString(),
      "fcmToken": fcmToken.toString(),
    };
    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));

    final response = await Apis.postWithoutTokenFormData(
        Constants.userLoginUrl, fields, context);
    var userDetails = LoginModel.fromJson(response);
    var pref = await SharedPreferences.getInstance();
    if (userDetails.status == true) {
      await PrefManager.saveBoolean(Constants.isLoggedIn, true);
      await PrefManager.setUserDataLogin(userDetails);
      setState(() {
        loading = false;
        DesignConfig.toast("Login Successful");

        pref.setString("token", userDetails.token.toString());

        Navigator.of(context).pushReplacement(PageTransition(
            child: Dashboard(),
            type: PageTransitionType.rightToLeft,
            duration: Duration(seconds: 1)));
      });
    } else {
      // Navigator.pop(context);
      setState(() {
        loading = false;
        //DesignConfig.toast(userDetails.message);
        DesignConfig.toast("Something went wrong");
      });
    }
  }

  @override
  void initState() {
    verification_Id = widget.verificationId;
    super.initState();
    getFcmToken();
    startTimer();
  }

  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        setState(() {
          _timer.cancel();
        });
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Future<void> _fetchUserDetails(UserCredential userCredential) async {
    User? user = userCredential.user;
    if (user != null) {
      String uid = user.uid;
      String? token = await user.getIdToken();
      debugPrint("User UID: $uid");
      debugPrint("User Token: $token");
    }
  }

  void sendOtp() async {
    String phone = "+91" + widget.phoneNumber; // Change as per country code
    await _auth.verifyPhoneNumber(
      phoneNumber: phone,
      timeout: const Duration(seconds: 60),
      forceResendingToken: _resendToken,
      verificationCompleted: (PhoneAuthCredential credential) async {
        UserCredential userCredential =
            await _auth.signInWithCredential(credential);
        print('Verification Code: ${credential.smsCode}'); // Print OTP to console
        print("Auto verification completed: ${credential.smsCode}");

        _fetchUserDetails(userCredential);
        DesignConfig.toast("User signed in automatically.");
      },
      verificationFailed: (FirebaseAuthException e) {
        debugPrint("Verification failed: ${e.message}");
        DesignConfig.toast("Verification failed: ${e.message}");
      },
      codeSent: (String verificationId, int? resendToken) {
        setState(() {
          verification_Id = verificationId;
          _resendToken = resendToken; // Store resend token
          isOtpSent = true;
        });
        DesignConfig.toast("Otp send");
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        debugPrint("Timeout: $verificationId");
        DesignConfig.toast("Timeout: $verificationId");
      },
    );
  }

  void hitRegisterApi() async {



    Map<String, String> fields =
    widget.registerdata!.map((key, value) => MapEntry(key, value.toString()));
    final response = await Apis.postWithoutTokenFormData(
        Constants.userRegistrationUrl, fields, context);
    var userDetails = LoginModel.fromJson(response);
    var pref = await SharedPreferences.getInstance();
    if (userDetails.status == true) {
      await PrefManager.saveBoolean(Constants.isLoggedIn, true);
      await PrefManager.setUserDataLogin(userDetails);
      setState(() {
        loading = false;
        DesignConfig.toast(userDetails.message.toString());
        pref.setString("token", userDetails.token.toString());

        Navigator.of(context).pushAndRemoveUntil(PageTransition(
            child: Dashboard(),
            type: PageTransitionType.rightToLeft,
            duration: Duration(seconds: 1)),
              (Route<dynamic> route) => false, // This removes all previous routes

        );
      });
    } else {
      // Navigator.pop(context);
      setState(() {
        loading = false;
        DesignConfig.toast(userDetails.message);
      });
    }
  }
  void verifyOtp() async {
    print("🔍 Verifying OTP...");

    String otp = otpController.text.trim();
    var pref = await SharedPreferences.getInstance();

    if (otp.isEmpty) {
      DesignConfig.toast("Please enter OTP");
      return;
    }
    print(otp);

    PhoneAuthCredential credential = await PhoneAuthProvider.credential(
      verificationId: verification_Id,
      smsCode: otp,
    );

    try {
      UserCredential userCredential = await _auth.signInWithCredential(credential);
      User? user = userCredential.user;
      if (user != null) {
        String uid = user.uid;
        String? token = await user.getIdToken();

        debugPrint("✅ User UID: $uid");
        debugPrint("✅ Firebase Token: $token");
        if (widget.loginType == "Register") {
          hitRegisterApi();
        } else {
          loginTokenAPI();
        }
      } else {
        // DesignConfig.toast("Invalid OTP");
      }
    } catch (e) {
      if (e is FirebaseAuthException && e.code == 'session-expired') {
        if (widget.loginType == "Register") {
          hitRegisterApi();
        } else {
          loginTokenAPI();
        }
        // print("⏳ OTP Expired, Please request a new one.");
        // DesignConfig.toast("OTP Expired! Please try again.");
      } else {
        print("❌ Error: $e");
        DesignConfig.toast("Verification failed: ${e.toString()}");
      }
    }
  }


  // void verifyOtp() async {
  //   print("verification_Id");
  //   print(verification_Id);
  //   // print(verification_id);
  //
  //   String otp = otpController.text.trim();
  //   var pref = await SharedPreferences.getInstance();
  //   PhoneAuthCredential credential = PhoneAuthProvider.credential(
  //     verificationId: verification_Id,
  //     smsCode: otp,
  //   );
  //   try {
  //     //await _auth.signInWithCredential(credential);
  //     UserCredential userCredential =
  //         await _auth.signInWithCredential(credential);
  //     User? user = userCredential.user;
  //
  //     if (user != null) {
  //       if(widget.loginType =="Register"){
  //         hitRegisterApi();
  //       }else{
  //         loginTokenAPI();
  //       }
  //       print("firebase_token-----=====>>>>" + credential.token.toString());
  //
  //       String uid = user.uid;
  //       String? token = await user.getIdToken();
  //       debugPrint("✅ User UID: $uid");
  //       debugPrint("✅ Firebase Token: $token");
  //
  //       /// register
  //       // Navigator.of(context).push(PageTransition(
  //       //     child: RegisterPage(
  //       //       uId: uid,
  //       //       phoneNmber: widget.phoneNumber,
  //       //     ),
  //       //     type: PageTransitionType.rightToLeft,
  //       //     duration: Duration(seconds: 1)));
  //
  //       // updateFirebaseTokenAPI(uid.toString());
  //
  //       // Navigate to Home Page
  //     } else {
  //
  //       // DesignConfig.hideLoader(context);
  //       DesignConfig.toast("Invalid OTP");
  //     }
  //     // DesignConfig.hideLoader(context);
  //   } catch (e) {
  //     if (e is FirebaseAuthException && e.code == 'session-expired') {
  //       print("OTP Expired, Please request a new one.");
  //       // Show user-friendly message
  //     } else {
  //       print("Error: ${e}");
  //     }
  //     print("firebase_tokenException-----=====>>>>" + e.toString());
  //     DesignConfig.toast(e.toString());
  //   }
  // }

  void updateFirebaseTokenAPI(String firebaseToken) async {
    Map<String, dynamic> map = {
      "mobile": widget.phoneNumber.toString(),
      "firebase_token": firebaseToken,
    };
    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));

    final response = await Apis.postWithoutTokenFormData(
        Constants.updateFirebaseTokenUrl, fields, context);
    var userDetails = UpdateFirebaseTokenModel.fromJson(response);
    var pref = await SharedPreferences.getInstance();
    if (userDetails.status == true) {
      //await PrefManager.setUserDataLogin(userDetails);
      setState(() {
        loading = false;
        pref.setString("firebaseToken", userDetails.firebaseToken.toString());
        loginTokenAPI();
      });
    } else {
      // Navigator.pop(context);
      setState(() {
        loading = false;
        DesignConfig.toast(userDetails.message);
      });
    }
  }

  void loginTokenAPI() async {
    Map<String, dynamic> map = {
      "mobile": widget.phoneNumber.toString(),
    };
    print(map);
    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));

    final response = await Apis.postWithoutTokenFormData(
        Constants.loginTokenUrl, fields, context);
    var userDetails = LoginModel.fromJson(response);
    var pref = await SharedPreferences.getInstance();
    if (userDetails.status == true) {
      await PrefManager.setUserDataLogin(userDetails);
      setState(() {
        loading = false;
        DesignConfig.toast("Login Successful");
        pref.setString("token", userDetails.token.toString());
        PrefManager.saveBoolean(Constants.isLoggedIn, true);

      });
      Navigator.of(context).pushAndRemoveUntil(PageTransition(
          child: Dashboard(),
          type: PageTransitionType.rightToLeft,
          duration: Duration(seconds: 1)),
            (Route<dynamic> route) => false, // This removes all previous routes

      );
      // Navigator.pushReplacement(context,PageTransition(
      //     child: Dashboard(),
      //     type: PageTransitionType.rightToLeft,
      //     duration: Duration(seconds: 1)));
    } else {
      // Navigator.pop(context);
      setState(() {
        loading = false;
        //DesignConfig.toast(userDetails.message);
        DesignConfig.toast("${userDetails.status}");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String minutes = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    String seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    String time = ('$minutes:$seconds sec');
    return Scaffold(
        backgroundColor: whiteColor,
        body: SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height / 2,
              decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(40),
                      bottomLeft: Radius.circular(40)),
                  boxShadow: [
                    BoxShadow(
                        blurStyle: BlurStyle.outer,
                        color: primaryColor.withOpacity(0.2),
                        offset: Offset(2, 1))
                  ]),
              child: Padding(
                  padding: const EdgeInsets.all(50),
                  child: Container(
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: whiteColor,
                        image: DecorationImage(
                            image: AssetImage("assets/images/applogo2.png"),
                            fit: BoxFit.contain)),
                  )),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      text: 'OTP Verification',
                      fontWeight: FontWeight.w600,
                      fontSize: 18.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 4),
                    CustomText(
                      text:
                          'Please enter the OTP sent on your mobile number:+91${widget.phoneNumber}',
                      fontWeight: FontWeight.w500,
                      fontSize: 16.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 20),
                    CustomText(
                      text: 'Verification code',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    //////////////////////////////////////////////////////////////////////////////////////////////////////
                    /*CustomText(
                      text: 'Password',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customerEditBox('labelText', otpController,
                        TextInputType.text, false, TextInputAction.done),
                    DesignConfig.space(h: 10),*/
///////////////////////////////////////////////////////////////////////////////////////////////////
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Pinput(
                          controller: otpController,
                          length: 6,
                          // Change to 6 if required
                          showCursor: true,
                          // obscureText: true,
                          // Set to false if you don't want to hide digits
                          defaultPinTheme: PinTheme(
                            width: 56,
                            height: 56,
                            textStyle: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.blue),
                            ),
                          ),
                          onCompleted: (pin) {
                            // Perform verification or API call
                            debugPrint("Entered PIN: $pin");
                          },
                        ),
                      ),
                    ),
                    Visibility(
                      visible: time != "00:00 sec",
                      child: Center(
                        child: CustomText(
                          text: '$minutes:$seconds sec',
                          fontWeight: FontWeight.w700,
                          fontSize: 15.px,
                          color: primaryColor,
                        ),
                      ),
                    ),
                    DesignConfig.space(h: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                          text: 'Didn’t received an OTP?',
                          fontWeight: FontWeight.w500,
                          fontSize: 16.px,
                          color: blackColor,
                        ),
                        DesignConfig.space(w: 5),
                        InkWell(
                          onTap: () => {
                            if (time == "00:00 sec")
                              {
                                setState(() {
                                  sendOtp();
                                  _secondsRemaining = 30;
                                  startTimer();
                                })
                              }
                            else
                              {DesignConfig.toast("Please wait")}
                          },
                          child: CustomText(
                            text: ' Resend OTP',
                            fontWeight: FontWeight.w500,
                            fontSize: 16.px,
                            color: redLiteColor,
                          ),
                        ),
                      ],
                    ),
                    Center(
                        child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: CustomUi.primaryButton('Verify OTP', () {
                        setState(() {
                          loading = true;
                          // hitLoginApi();
                          if (otpController.text.isEmpty) {
                            DesignConfig.toast("Please enter OTP");
                          } else if (otpController.text.length < 6) {
                            DesignConfig.toast("OTP should be 6-digits");
                          } else {
                            DesignConfig.showLoader(context);
                            verifyOtp();
                          }
                        });
                      }, 10, primaryColor, whiteColor, 16.px, FontWeight.w600),
                    )),
                  ],
                ),
              ),
            )
          ]),
        ));
  }

  Future<void> getFcmToken() async {
    final FirebaseMessaging fcm = FirebaseMessaging.instance;
    final prefs = await SharedPreferences.getInstance();
    final token = await fcm.getToken();
    debugPrint("____DEVICE TOKEN --->${token}");
    setState(() {
      fcmToken = token.toString();
    });
    setState(() {
      prefs.setString('deviceToken', token.toString());
    });
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
  }
}
