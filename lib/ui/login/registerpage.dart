import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pinput/pinput.dart';
import 'package:rainboweduzone/ui/dashboard/PhoneAuthService.dart';
import 'package:rainboweduzone/ui/login/otppage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../common/app_colors.dart';
import '../../common/custom_text.dart';
import '../../common/custom_ui.dart';
import '../../common/prefmanager.dart';
import '../../network/Apis.dart';
import '../../network/Constants.dart';
import '../../network/model/login/loginmodel.dart';
import '../../styles/design.dart';
import '../dashboard/dashboard.dart';

class RegisterPage extends StatefulWidget {
  final uId;
  final phoneNmber;
  final route;

  const RegisterPage(
      {super.key, required this.uId, required this.phoneNmber, this.route});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  var fcmToken = "";
  bool loading = false;
  final PhoneAuthService phoneAuthService =
      PhoneAuthService(); // ✅ Create instance
  final FirebaseAuth _auth = FirebaseAuth.instance;
  String verification_Id = "";
  int? _resendToken; // Store the resend token
  bool otpSent = false;

  void hitRegisterApi() async {
    Map<String, dynamic> map = {
      "name": userNameController.text.toString(),
      "mobile": mobileController.text.toString(),
      "email": "${emailController.text.toString()}@gmail.com",
      "password": passwordController.text.toString(),
      "firebase_token": widget.uId.toString(),
      "fcmToken": fcmToken.toString(),
    };

    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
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
  void initState() {
    super.initState();
    // emailController.addListener(() {
    //   // Prevent typing @gmail.com or any domain
    //   String text = emailController.text;
    //   if (text.contains('@')) {
    //     emailController.text = text.split('@')[0]; // Keep only prefix
    //     emailController.selection = TextSelection.fromPosition(
    //         TextPosition(offset: emailController.text.length));
    //   }
    // });
    getFcmToken();
    mobileController.text = widget.phoneNmber.toString();
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                          fit: BoxFit.contain,
                        )),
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
                      text: 'Register to continue',
                      fontWeight: FontWeight.w600,
                      fontSize: 18.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 20),
                    CustomText(
                      text: 'Name',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customerEditBox('labelText', userNameController,
                        TextInputType.text, false, TextInputAction.next),
                    DesignConfig.space(h: 20),
                    CustomText(
                      text: 'Mobile. No',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customPhoneEditBox91('labelText', mobileController,
                        TextInputType.number, "", false),
                    DesignConfig.space(h: 10),
                    // Visibility(
                    //   visible: otpSent == true,
                    //   child: Center(
                    //     child: Padding(
                    //       padding: const EdgeInsets.all(16.0),
                    //       child: Pinput(
                    //         controller: otpController,
                    //         length: 6,
                    //         // Change to 6 if required
                    //         showCursor: true,
                    //         obscureText: true,
                    //         // Set to false if you don't want to hide digits
                    //         defaultPinTheme: PinTheme(
                    //           width: 56,
                    //           height: 56,
                    //           textStyle: const TextStyle(
                    //               fontSize: 22, fontWeight: FontWeight.bold),
                    //           decoration: BoxDecoration(
                    //             borderRadius: BorderRadius.circular(8),
                    //             border: Border.all(color: Colors.blue),
                    //           ),
                    //         ),
                    //         onCompleted: (pin) {
                    //           // Perform verification or API call
                    //           debugPrint("Entered PIN: $pin");
                    //         },
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    // InkWell(
                    //   onTap: () {
                    //     if (mobileController.text.isEmpty) {
                    //       DesignConfig.toast(
                    //           "Phone number should not be empty");
                    //     } else if (mobileController.text.length < 10) {
                    //       DesignConfig.toast(
                    //           "phone number should be 10 digits");
                    //     } else {
                    //       setState(() {
                    //         if (otpSent) {
                    //           _verifyPhoneNumber();
                    //         } else {
                    //           _verifyOTP();
                    //         }
                    //       });
                    //     }
                    //   },
                    //   child: Align(
                    //     alignment: Alignment.centerRight,
                    //     child: CustomText(
                    //       text: otpSent == false ? "send otp" : "verify otp",
                    //       fontWeight: FontWeight.w500,
                    //       fontSize: 16.px,
                    //       color: redLiteColor,
                    //     ),
                    //   ),
                    // ),
                    /*Visibility(
                      visible: time != "00:00 sec" && otpSent == true,
                      child: Center(
                        child: CustomText(
                          text: '$minutes:$seconds sec',
                          fontWeight: FontWeight.w700,
                          fontSize: 15.px,
                          color: primaryColor,
                        ),
                      ),
                    ),*/
                    /*DesignConfig.space(h: 10),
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
                    CustomText(
                      text: 'Email Id',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    // CustomUi.customerEditBox(
                    //     'labelText',
                    //     emailController,
                    //     TextInputType.emailAddress,
                    //     false,
                    //     TextInputAction.next),

                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: whiteColor,
                        boxShadow: [
                          BoxShadow(
                            color: greyColor.withOpacity(0.2),
                            offset: Offset(0.0, 1.0), //(x,y)
                            blurRadius: 6.0,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              textAlign: TextAlign.start,
                              controller: emailController,
                              keyboardType: TextInputType
                                  .emailAddress, // Ensures '@' is easily accessible
                              textInputAction: TextInputAction.next,
                              // readOnly: false,
                              decoration: InputDecoration(
                                // suffixText: "@gmail.com",
                                contentPadding:
                                    EdgeInsets.only(left: 15, right: 15),
                                border: InputBorder.none,
                                // isDense: false,
                                // suffixStyle:
                                //     TextStyle(color: blackColor, fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    DesignConfig.space(h: 10),
                    CustomText(
                      text: 'Password',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customerEditBox('labelText', passwordController,
                        TextInputType.text, false, TextInputAction.done),
                    DesignConfig.space(h: 10),
                    loading
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : Center(
                            child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: CustomUi.primaryButton('Send OTP', () {
                              if (userNameController.text.toString().isEmpty) {
                                DesignConfig.toast("User name required");
                              } else if (mobileController.text
                                  .toString()
                                  .isEmpty) {
                                DesignConfig.toast("Mobile number required");
                              } else if (mobileController.text.length < 10) {
                                DesignConfig.toast(
                                    "Please enter 10 digit mobile number");
                              } else if (emailController.text.isEmpty) {
                                DesignConfig.toast("Email Id required");
                              } else if (passwordController.text.isEmpty) {
                                DesignConfig.toast("Please enter password");
                              } else if (passwordController.text.length < 8) {
                                DesignConfig.toast(
                                    "Password must be at least 8 characters long");
                              } else {
                                setState(() {
                                  loading = true;
                                  /*if(otpSent==true){
                                    _verifyOTP();
                                  }*/
                                  Map<String, dynamic> map = {
                                    "name": userNameController.text.toString(),
                                    "mobile": mobileController.text.toString(),
                                    "email":
                                        "${emailController.text.toString()}",
                                    "password":
                                        passwordController.text.toString(),
                                    "firebase_token": widget.uId.toString(),
                                    "fcmToken": fcmToken.toString(),
                                  };
                                  sendOTP(map);
                                  // hitRegisterApi();

                                  /*if (widget.route == "OTP") {
                                    // send Otp
                                    sendOTP();
                                  } else {
                                    hitRegisterApi();
                                  }*/
                                });
                              }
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

  void _verifyPhoneNumber() async {
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: "+91" + mobileController.text,
      verificationCompleted: (phoneAuthCredential) {},
      verificationFailed: (error) {
        print(error.toString());
      },
      codeSent: (verificationId, forceResendingToken) {
        setState(() {
          print("Top");
          otpSent = true;
          verification_Id = verificationId;
        });
      },
      codeAutoRetrievalTimeout: (verificationId) {
        print("Auto Retireval timeout");
      },
    );
  }

  void sendOTP(map) async {
    print("+91" + mobileController.text);
    await _auth.verifyPhoneNumber(
      phoneNumber: "+91${mobileController.text}",
      timeout: const Duration(seconds: 60),

      forceResendingToken: _resendToken,
      // Use the resend token to avoid reCAPTCHA

      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
        print(
            'Verification Code: ${credential.smsCode}'); // Print OTP to console
        print("Auto verification completed: ${credential.smsCode}");

        setState(() {
          loading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Phone verified automatically")));
      },
      verificationFailed: (FirebaseAuthException e) {
        setState(() {
          loading = false;
        });
        Fluttertoast.showToast(msg: "${e.message}");
        // ScaffoldMessenger.of(context).showSnackBar(
        //     SnackBar(content: Text("${e.message}" ?? "Verification Failed")));
      },

      codeSent: (String verificationId, int? resendToken) {
        setState(() {
          verification_Id = verificationId;
          _resendToken = resendToken; //// Store resend token
          otpSent = true;
          loading = false;
          // startTimer();
          DesignConfig.toast("Otp send");
        });

        Navigator.of(context).push(PageTransition(
            child: OTPPage(
              phoneNumber: "${mobileController.text}",
              verificationId: verificationId,
              loginType: "Register",
              registerdata: map,
            ),
            type: PageTransitionType.rightToLeft,
            duration: Duration(seconds: 1)));

        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("OTP Sent")));
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        setState(() {
          loading = false;
          verification_Id = verificationId;
        });
      },
    );
  }

  void _verifyOTP() async {
    try {
      final cred = PhoneAuthProvider.credential(
          verificationId: verification_Id, smsCode: otpController.text);

      await FirebaseAuth.instance.signInWithCredential(cred);
    } catch (e) {
      print(e.toString());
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
}
