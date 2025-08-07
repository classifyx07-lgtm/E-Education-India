import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:page_transition/page_transition.dart';
import 'package:rainboweduzone/network/model/login/loginmodel.dart';
import 'package:rainboweduzone/ui/dashboard/privacypolicy/privacypolicy.dart';
import 'package:rainboweduzone/ui/dashboard/termsandconditions/termandcondition.dart';
import 'package:rainboweduzone/ui/login/otppage.dart';
import 'package:rainboweduzone/ui/login/registerpage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../common/app_colors.dart';
import '../../common/custom_text.dart';
import '../../common/custom_ui.dart';
import '../../common/prefmanager.dart';
import '../../network/Apis.dart';
import '../../network/Constants.dart';
import '../../network/model/updatefirebasetokenmodel/updatefirebasetokenmodel.dart';
import '../../styles/design.dart';
import '../dashboard/dashboard.dart';
import 'forgot_password.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  TextEditingController userNameController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  var fcmToken = "";
  var studentId = "";
  bool loading = false;
  bool otpSent = false;
  late Timer _timer;
  int _secondsRemaining = 30;
  bool loadingProgress = false;
  String verification_id = "";
  int? _resendToken; // Store the resend token
  bool isEmailLogin = true;
  @override
  void initState() {
    super.initState();
    getFcmToken();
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

  void hitLoginApi() async {
    Map<String, dynamic> map = {
      "mobile": "${userNameController.text.toString()}", //+91
      "password": otpController.text.toString().trim()
    };
    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));

    final response = await Apis.postWithoutTokenFormData(
        Constants.userLoginUrl, fields, context);
    var userDetails = LoginModel.fromJson(response);
    var pref = await SharedPreferences.getInstance();
    if (userDetails.status == true) {
      if(userDetails.token != null){
        await PrefManager.setUserDataLogin(userDetails);
        setState(() {
          loading = false;
          DesignConfig.toast("Login Successful");
          pref.setString("token", userDetails.token.toString());
          PrefManager.saveBoolean(Constants.isLoggedIn, true);
        });
        Navigator.of(context).pushReplacement(PageTransition(
            child: Dashboard(),
            type: PageTransitionType.rightToLeft,
            duration: Duration(seconds: 1)));
      }else{
        setState(() {
          loading = false;
        });
        Fluttertoast.showToast(msg: "${userDetails.message}");
      }

    } else {
      // Navigator.pop(context);
      setState(() {
        loading = false;
        DesignConfig.toast(userDetails.message);
      });
    }
  }

  // **Send OTP**
  void sendOTP() async {
    print("+91" + userNameController.text);
    await _auth
        .verifyPhoneNumber(
          phoneNumber: "+91${userNameController.text}",
      timeout: const Duration(seconds: 60),
          forceResendingToken: _resendToken,
          // Use the resend token to avoid reCAPTCHA
          verificationCompleted: (PhoneAuthCredential credential) async {
            await _auth.signInWithCredential(credential);
            print('Verification Code: ${credential.smsCode}'); // Print OTP to console
            print("Auto verification completed: ${credential.smsCode}");
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Phone verified automatically")));
          },
          verificationFailed: (FirebaseAuthException e) {
            DesignConfig.hideLoader(context);
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(e.message ?? "Verification Failed")));
          },
          codeSent: (String verificationId, int? resendToken) {
            DesignConfig.hideLoader(context);
            print(verification_id);
            setState(() {
              verification_id = verificationId;
              _resendToken = resendToken; //// Store resend token
              otpSent = true;
            });

            print("verification_Id");
            print(verification_id);
            DesignConfig.toast("Otp send");
            Navigator.of(context).push(PageTransition(
                child: OTPPage(
                  phoneNumber: "${userNameController.text}",
                  verificationId: verification_id,
                  loginType: "Login",
                ),
                type: PageTransitionType.rightToLeft,
                duration: Duration(seconds: 1)));
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text("OTP Sent")));
          },
          codeAutoRetrievalTimeout: (String verificationId) {
            DesignConfig.hideLoader(context);
            setState(() {
              verification_id = verificationId;
            });
          },
        )
        .whenComplete(() {});
  }

  // **Verify OTP**

  Future<void> _fetchUserDetails(UserCredential userCredential) async {
    User? user = userCredential.user;
    if (user != null) {
      String uid = user.uid;
      String? token = await user.getIdToken();
      debugPrint("User UID: $uid");
      debugPrint("User Token: $token");
      updateFirebaseTokenAPI(uid);
    }
  }

  /*void getFirebaseTokenAPI(String uid) async {
    Map<String, dynamic> map = {
      "mobile": userNameController.text.toString(),
    };
    // Convert to Map<String, String>
    Map<String, String> fields =
    map.map((key, value) => MapEntry(key, value.toString()));

    final response = await Apis.postWithoutTokenFormData(
        Constants.getFirebaseTokenUrl, fields, context);
    var userDetails = GetFirebaseTokenModel.fromJson(response);
    var pref = await SharedPreferences.getInstance();
    if (userDetails.status == true) {
      setState(() {
        loading = false;
        if (userDetails.firebaseToken != null) {
          pref.setString("firebaseToken", userDetails.firebaseToken.toString());
          loginTokenAPI();
        } else {
          updateFirebaseTokenAPI(uid);
        }
      });
    } else {
      // Navigator.pop(context);
      setState(() {
        loading = false;
        updateFirebaseTokenAPI(uid);
      });
    }
  }*/
  void updateFirebaseTokenAPI(String firebaseToken) async {
    Map<String, dynamic> map = {
      "mobile": userNameController.toString(),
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
        Navigator.of(context).push(PageTransition(
            child: RegisterPage(
              uId: firebaseToken,
              phoneNmber: userNameController.text.toString().trim(),
              route: "OTP",
            ),
            type: PageTransitionType.rightToLeft,
            duration: Duration(seconds: 1)));
        DesignConfig.toast(userDetails.message);
      });
    }
  }

  void loginTokenAPI() async {
    Map<String, dynamic> map = {
      "mobile": userNameController.text.toString(),
    };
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
        Navigator.of(context).pushReplacement(PageTransition(
            child: Dashboard(),
            type: PageTransitionType.rightToLeft,
            duration: Duration(seconds: 1)));
      });
    } else {
      // Navigator.pop(context);
      setState(() {
        loading = false;
        DesignConfig.toast(userDetails.message);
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
                    decoration: const BoxDecoration(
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
                      text: 'Welcome!',
                      fontWeight: FontWeight.w500,
                      fontSize: 16.px,
                      color: redLiteColor,
                    ),
                    DesignConfig.space(h: 4),
                    CustomText(
                      text: 'Login to continue',
                      fontWeight: FontWeight.w600,
                      fontSize: 18.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),

                    Container(
                        height: 50,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1, color: Colors.grey),
                            borderRadius: BorderRadius.circular(10)),
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Row(
                            children: [
                              Expanded(
                                child: CustomUi.primaryButton("Login with Password", () {
                                  setState(() {
                                    isEmailLogin = true;
                                  });
                                },
                                    10,
                                    isEmailLogin ? primaryColor : optUnFill,
                                    isEmailLogin ? whiteColor : primaryColor,
                                    11.px,
                                    FontWeight.w600),

                              ),
                              Expanded(
                                child: CustomUi.primaryButton("Login with OTP",
                                    () {
                                  setState(() {
                                    isEmailLogin = false;
                                  });
                                },
                                    10,
                                    isEmailLogin ? optUnFill : primaryColor,
                                    isEmailLogin ? primaryColor : whiteColor,
                                    11.px,
                                    FontWeight.w600),


                              )
                            ],
                          ),
                        )),
                    DesignConfig.space(h: 10),

                    DesignConfig.space(h: 20),
                    CustomText(
                      text: 'Mobile. No',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customPhoneEditBox91('labelText',
                        userNameController, TextInputType.number, "", false),
                    DesignConfig.space(h: 10),
                    //////////////////////////////////////////////////////////////////////////////////////////////////////
                    isEmailLogin
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: 'Password',
                                fontWeight: FontWeight.w500,
                                fontSize: 14.px,
                                color: blackColor,
                              ),
                              DesignConfig.space(h: 10),
                              CustomUi.customerEditBox(
                                  'labelText',
                                  otpController,
                                  TextInputType.text,
                                  false,
                                  TextInputAction.done),
                              DesignConfig.space(h: 10),
                            ],
                          )
                        : Container(),

///////////////////////////////////////////////////////////////////////////////////////////////////

                    /* Visibility(
                      visible: otpSent == true,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Pinput(
                            controller: otpController,
                            length: 6,
                            // Change to 6 if required
                            showCursor: true,
                            obscureText: true,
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
                    ),
                    Visibility(
                      visible: time != "00:00 sec" && otpSent == true,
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
                    Visibility(
                      visible: otpSent == true,
                      child: Row(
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
                                    sendOTP();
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
                    ),*/

                    Center(
                        child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: loading
                          ? CircularProgressIndicator()
                          : CustomUi.primaryButton(
                              isEmailLogin ? "Login" : "Send OTP", () {
                              //otpSent ? "Verify OTP" : "Send OTP"
                              if (isEmailLogin) {
                                if (userNameController.text
                                    .toString()
                                    .isEmpty) {
                                  DesignConfig.toast("Mobile number required");
                                } else if (userNameController.text.length <
                                    10) {
                                  DesignConfig.toast(
                                      "Please enter 10 digit mobile number");
                                } else {
                                  setState(() {
                                    loading = true;

                                    hitLoginApi();
                                    //getFirebaseTokenAPI();
                                    /*if (otpSent == true) {
                                    sendOTP();
                                  } else {
                                    if (otpController.text.isEmpty) {
                                      DesignConfig.toast(
                                          "Mobile number required");
                                    } else {}
                                    verifyOTP();
                                  }*/
                                  });
                                }
                              } else {
                                DesignConfig.showLoader(context);
                                // loginTokenAPI();
                                checkUser();
                              }
                            }, 10, primaryColor, whiteColor, 16.px,
                              FontWeight.w600),
                    )),
                    // InkWell(
                    //   onTap: () {
                    //     sendOTP();
                    //   },
                    //   child: CustomText(
                    //     text: 'LogOut',
                    //     fontWeight: FontWeight.w500,
                    //     fontSize: 14.px,
                    //     color: primaryColor,
                    //     linethrough: TextDecoration.underline,
                    //     lineThroughColor: primaryColor,
                    //   ),
                    // ),
                    Center(
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).push(PageTransition(
                              child: RegisterPage(
                                uId: "",
                                phoneNmber: "",
                              ),
                              type: PageTransitionType.rightToLeft,
                              duration: Duration(seconds: 1)));
                        },
                        child: CustomText(
                          text: 'Register',
                          fontWeight: FontWeight.w500,
                          fontSize: 14.px,
                          color: primaryColor,
                          linethrough: TextDecoration.underline,
                          lineThroughColor: primaryColor,
                        ),
                      ),
                    ),
                    DesignConfig.space(h: 15),
                    Center(
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).push(PageTransition(
                              child: ForgotPassword(),
                              type: PageTransitionType.rightToLeft,
                              duration: Duration(seconds: 1)));
                        },
                        child: CustomText(
                          text: 'Forgot Password?',
                          lineThroughColor: primaryColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 14.px,
                          color: primaryColor,
                          linethrough: TextDecoration.underline,
                        ),
                      ),
                    ),
                    DesignConfig.space(h: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            /// chrome redirection
                            Navigator.of(context).push(PageTransition(
                                child: const PrivacyPolicyScreen(),
                                type: PageTransitionType.rightToLeft,
                                duration: Duration(seconds: 1)));
                            // _launchURLPrivacy();
                          },
                          child: CustomText(
                            text: 'Privacy Policy',
                            fontWeight: FontWeight.w500,
                            fontSize: 14.px,
                            color: primaryColor,
                            linethrough: TextDecoration.underline,
                            lineThroughColor: primaryColor,
                          ),
                        ),
                        DesignConfig.space(w: 20),
                        InkWell(
                          onTap: () {
                            /// chrome redirection
                            // _launchURLTerms();
                            Navigator.of(context).push(PageTransition(
                                child: const TermsAndConditionScreen(
                                  type: "Terms And Conditions",
                                  url: "https://rainboweduzone.com/terms",
                                ),
                                type: PageTransitionType.rightToLeft,
                                duration: Duration(seconds: 1)));
                          },
                          child: CustomText(
                            text: 'Terms & Conditions',
                            fontWeight: FontWeight.w500,
                            fontSize: 14.px,
                            color: primaryColor,
                            linethrough: TextDecoration.underline,
                            lineThroughColor: primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )
          ]),
        ));
  }

  _launchURLPrivacy() async {
    final Uri url = Uri.parse('https://rainboweduzone.com/policy');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  _launchURLTerms() async {
    final Uri url = Uri.parse('https://rainboweduzone.com/terms');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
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

  void checkUser() async {
    Map<String, dynamic> map = {
      "mobile": userNameController.text.toString(),
    };
    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));

    final response = await Apis.postWithoutTokenFormData(
        Constants.loginTokenUrl, fields, context);
    var userDetails = LoginModel.fromJson(response);
    var pref = await SharedPreferences.getInstance();
    if (userDetails.status == true) {
      sendOTP();
    } else {
      DesignConfig.hideLoader(context);

      // Navigator.pop(context);
      //DesignConfig.toast(userDetails.message);
      DesignConfig.toast("${userDetails.message}");
    }
  }
}
