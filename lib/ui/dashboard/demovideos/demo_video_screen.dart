import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rainboweduzone/network/model/createordermodel/CreateOrderModel.dart';
import 'package:rainboweduzone/network/model/nonpurchasecourse/non_purchase_courses.dart';
import 'package:rainboweduzone/ui/dashboard/my_courses/MyCoursesScreen.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../../common/app_colors.dart';
import '../../../common/custom_text.dart';
import '../../../common/prefmanager.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/addstudentcourse/add_student_course_model.dart';
import '../../../network/model/verifyreferral/VerifyReferralCodeModel.dart';
import '../../../styles/design.dart';

class DemoVideoScreen extends StatefulWidget {
  final List<DemoVideos>? demoVideoList;
  final String? amountCourse;
  final String? courseId;
  final String? referral_code;
  final String? courseName;

  const DemoVideoScreen(this.demoVideoList, this.amountCourse, this.courseId,
      this.referral_code, this.courseName,
      {super.key});

  @override
  State<DemoVideoScreen> createState() => _DemoVideoScreenState();
}

class _DemoVideoScreenState extends State<DemoVideoScreen> {
  TextEditingController referralController = TextEditingController();
  bool loading = false;
  bool loadingEnroll = false;
  bool loadingApply = false;
  bool? checkReferral = true;
  String? email = "";
  String? phoneNo = "";

  late Razorpay _razorpay;
  late YoutubePlayerController _controller;
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  double _currentVolume = 50;
  ScrollController? _scrollController;

  @override
  void initState() {
    super.initState();
    PrefManager.getUserData().then((value) => {
          email = value.details!.email.toString(),
          phoneNo = value.details!.mobile.toString()
        });
    /*if (widget.referral_code != "null") {
      referralController.text = widget.referral_code.toString();
    } else {
      referralController.text = "";
    }*/

    //referralController.text = widget.referral_code.toString();
    if (referralController.text.isNotEmpty) {
      checkReferral = false;
    } else {
      checkReferral = true;
    }
    referralController.addListener(() {
      print("Text changed: ${referralController.text}");
      if (referralController.text.isNotEmpty) {
        checkReferral = false;
      } else {
        checkReferral = true;
      }
    });

    _razorpay = Razorpay();

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);

    // Initialize the controller only if the demoVideoList is not empty
    if (widget.demoVideoList != null && widget.demoVideoList!.isNotEmpty) {
      String firstVideoUrl = widget.demoVideoList![0].youtubeUrl
          .toString(); // Assuming you have a 'videoUrl' in your model
      _controller = YoutubePlayerController(
        initialVideoId: YoutubePlayer.convertUrlToId(firstVideoUrl)!,
        flags: const YoutubePlayerFlags(
          autoPlay: false,
          mute: false,
        ),
      );
    }
  }

  void addStudentCourseApi(
    int status,
    String paymentId,
  ) async {
    var pref = await SharedPreferences.getInstance();
    loading = true;
    Map<String, dynamic> map = {
      "course_id": widget.courseId,
      "payment_id": paymentId,
      "payment_status": status,
      "amount": widget.amountCourse,
      "referral_id": referralController.text.toString().trim()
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
          child: MyCoursesScreen(),
          type: PageTransitionType.rightToLeft,
          duration: Duration(seconds: 1)));
    } else {
      loading = false;
      DesignConfig.toast(res.message.toString());

      // Handle error
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    addStudentCourseApi(1, response.paymentId.toString());

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Payment Successful!")));
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print("Payment Error: ${response.message}");
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Payment Failed!")));
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print("External Wallet Selected: ${response.walletName}");
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("External Wallet Selected")));
  }

  void _startPayment(String razorPayKey, String orderId, String amount) {
    var options = {
      'key': razorPayKey, // Replace with Razorpay Key
      'amount': amount, // Amount in paise (50000 = ₹500)
      'name': 'E education india',
      'order_id': orderId,
      'description': 'Payment for Order ${orderId}',
      'currency': 'INR',
      'theme': {'color': '#FF5733'},
      'prefill': {'contact': phoneNo, 'email': email}
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  void dispose() {
    _razorpay.clear(); // Dispose Razorpay instance
    referralController.dispose();
    super.dispose();
  }

  void _onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  // Function to update video URL
  void _playVideo(String url) {
    if (_controller != null) {
      _controller.load(YoutubePlayer.convertUrlToId(url)!);
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      appBar: isLandscape
          ? null
          : DesignConfig.appBar2(
              context, double.infinity, "${widget.courseName} Classes"),
      backgroundColor: colorBg,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                if (widget.demoVideoList != null &&
                    widget.demoVideoList!.isNotEmpty)
                  YoutubePlayerBuilder(
                    onEnterFullScreen: () {
                      SystemChrome.setEnabledSystemUIMode(
                          SystemUiMode.immersiveSticky);
                      SystemChrome.setPreferredOrientations([
                        DeviceOrientation.landscapeLeft,
                        DeviceOrientation.landscapeRight,
                      ]);
                    },
                    onExitFullScreen: () {
                      SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
                          overlays: SystemUiOverlay.values);
                      SystemChrome.setPreferredOrientations([
                        DeviceOrientation.portraitUp,
                      ]);
                    },
                    player: YoutubePlayer(
                      controller: _controller,
                      showVideoProgressIndicator: true,
                      progressIndicatorColor: primaryColor,
                      topActions: [
                        IconButton(
                          icon: Icon(Icons.volume_up, color: Colors.white),
                          onPressed: () {
                            _showVolumeControl(context); // Max Volume
                          },
                        ),

                        IconButton(
                          icon: Icon(Icons.replay_10, color: Colors.white),
                          onPressed: () {
                            _controller.seekTo(
                              _controller.value.position -
                                  Duration(seconds: 10),
                            );
                          },
                        ),

                        // Fast Forward Button
                        IconButton(
                          icon: Icon(Icons.forward_10, color: Colors.white),
                          onPressed: () {
                            _controller.seekTo(
                              _controller.value.position +
                                  Duration(seconds: 10),
                            );
                          },
                        ),

                        // Quality Selection (Custom Modal)
                        IconButton(
                          icon: Icon(Icons.high_quality, color: Colors.white),
                          onPressed: () {
                            _showQualitySelection(context);
                          },
                        ),
                      ],
                    ),
                    builder: (context, player) {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        height: isLandscape
                            ? MediaQuery.of(context).size.height
                            : MediaQuery.of(context).size.height *
                                0.3, // Adjust for normal mode
                        child: player,
                      );
                    },
                  ),
                Visibility(
                  visible: !isLandscape,
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.58,
                    child: SmartRefresher(
                      controller: _refreshController,
                      enablePullDown: true,
                      enablePullUp: false,
                      header: const WaterDropHeader(),
                      onRefresh: _onRefresh,
                      onLoading: _onLoading,
                      child: (loading)
                          ? const Center(child: CircularProgressIndicator())
                          : widget.demoVideoList!.isEmpty
                              ? Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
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
                                )
                              : artsyList(),
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// ✅ Fixed Buy Course Button at Bottom
          if (!isLandscape)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Visibility(
                visible: widget.demoVideoList!.isNotEmpty,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(5),
                  color: Colors.white, // Optional background color
                  child: buyCourse(),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showVolumeControl(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Adjust Volume",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Slider(
                    value: _currentVolume,
                    min: 0,
                    max: 100,
                    divisions: 10,
                    label: _currentVolume.round().toString(),
                    onChanged: (double value) {
                      setState(() {
                        _currentVolume = value;
                      });
                      _controller.setVolume(value.toInt()); // Update volume
                    },
                  ),
                  Text("Volume: ${_currentVolume.toInt()}%",
                      style: TextStyle(fontSize: 16)),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showQualitySelection(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Ensures the modal adjusts to content height
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(15),
          constraints: BoxConstraints(
            maxHeight:
                MediaQuery.of(context).size.height * 0.5, // Limits height
          ),
          child: SingleChildScrollView(
            // Prevents overflow
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Select Video Quality",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ListTile(
                  title: Text("Auto"),
                  onTap: () {
                    Navigator.pop(context);
                    _controller.load(_controller.metadata.videoId);
                  },
                ),
                ListTile(
                  title: Text("720p HD"),
                  onTap: () {
                    Navigator.pop(context);
                    _controller.load(_controller.metadata.videoId,
                        startAt: _controller.value.position.inSeconds);
                  },
                ),
                ListTile(
                  title: Text("480p"),
                  onTap: () {
                    Navigator.pop(context);
                    _controller.load(_controller.metadata.videoId,
                        startAt: _controller.value.position.inSeconds);
                  },
                ),
                ListTile(
                  title: Text("360p"),
                  onTap: () {
                    Navigator.pop(context);
                    _controller.load(_controller.metadata.videoId,
                        startAt: _controller.value.position.inSeconds);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// ✅ Updated List View (inside Expanded)
  Widget artsyList() {
    return ListView.builder(
      controller: _scrollController,
      //physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: widget.demoVideoList!.length,
      itemBuilder: (context, index) {
        var videoUrl = widget.demoVideoList![index].youtubeUrl
            .toString(); // Assuming you have a 'videoUrl' in your model
        return GestureDetector(
          onTap: () {
            // Play the video when tapped
            _playVideo(videoUrl);
          },
          child: Card(
            elevation: 5,
            color: whiteColor,
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(DesignConfig.setPngPath("video"), height: 40),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: "Title: ${widget.demoVideoList![index].title}",
                          color: blackColor,
                          fontSize: 14.px,
                          fontWeight: FontWeight.w500,
                        ),
                        const SizedBox(height: 5),
                        CustomText(
                          text:
                              "Description: ${widget.demoVideoList![index].description}",
                          color: blackColor,
                          fontSize: 12.px,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buyCourse() {
    return Card(
      color: primaryColor,
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      // margin: const EdgeInsets.all(5),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
                text: "Referral Code",
                fontSize: 14.px,
                align: TextAlign.start,
                color: whiteColor,
                fontWeight: FontWeight.w800),
            DesignConfig.space(h: 5),
            Row(
              children: [
                /* CustomUi.customerEditBox2('labelText', referralController,
                    TextInputType.text, false, TextInputAction.done),*/
                Expanded(
                  child: Container(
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
                    child: TextFormField(
                      textAlign: TextAlign.start,
                      controller: referralController,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.done,
                      readOnly: false!,
                      decoration: InputDecoration(
                          contentPadding: EdgeInsets.only(left: 15, top: 10),
                          border: InputBorder.none,
                          isDense: false,
                          suffixIcon: IconButton(
                            icon: Icon(Icons.clear),
                            // Change this to your desired icon
                            onPressed: () {
                              referralController.clear();
                            },
                          )),
                    ),
                  ),
                ),
                DesignConfig.space(w: 15),
                InkWell(
                  onTap: () {
                    /// hit verify referral code api
                    verifyReferralCodeApi();
                    loadingApply = true;
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 20),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      color: whiteColor,
                    ),
                    child: loadingApply
                        ? SizedBox(
                            height: 10,
                            width: 10,
                            child: CircularProgressIndicator())
                        : CustomText(
                            text: "Apply",
                            fontSize: 12.px,
                            color: primaryColor,
                            fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            DesignConfig.space(h: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                    text: "Amount: ₹ ${widget.amountCourse}/-",
                    fontSize: 14.px,
                    color: whiteColor,
                    fontWeight: FontWeight.w800),
                InkWell(
                  onTap: () {
                    /// PhonePe payment gateway

                    /*PhonepePg(
                            context: context,
                            amount: int.parse(widget.amountCourse.toString()),
                            courseId: widget.courseId.toString())
                        .init();*/

                    ///create order api
                    setState(() {
                      if (checkReferral == true) {
                        createOrderApi();
                        loadingEnroll = true;
                      } else {
                        DesignConfig.toast("Please verify the referral code");
                      }
                    });

                    //_startPayment();

                    /// razorpay
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 20),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      color: whiteColor,
                    ),
                    child: loadingEnroll
                        ? SizedBox(
                            height: 10,
                            width: 10,
                            child: CircularProgressIndicator())
                        : CustomText(
                            text: "Enroll Now",
                            fontSize: 12.px,
                            color: primaryColor,
                            fontWeight: FontWeight.w600),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  void createOrderApi() async {
    Map<String, dynamic> map = {
      "course_id": widget.courseId.toString(),
    };

    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
    final response = await Apis.postWithToken(
        Constants.razorpayCreateOrderUrl, fields, context);
    //print("response====>" + response.toString());
    var data = CreateOrderModel.fromJson(response);
    if (response != null) {
      if (data.status == true) {
        setState(() {
          loadingEnroll = false;
          var razorPayKey = data.keys!.key.toString();
          var orderId = data.orderId.toString();
          var amount = data.ordersData!.amount.toString();
          _startPayment(razorPayKey, orderId, amount);
        });
      } else {
        setState(() {
          loadingEnroll = false;
          DesignConfig.toast(data.message.toString());
        });
      }
    } else {
      // Handle error
      setState(() {
        loadingEnroll = false;
        DesignConfig.toast(data.message.toString());
      });
    }
  }

  Future<void> verifyReferralCodeApi() async {
    Map<String, dynamic> map = {
      "course_id": widget.courseId.toString(),
      "referral_code": referralController.text.toString().trim(),
    };

    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
    final response =
        await Apis.postWithToken(Constants.verifyReferral, fields, context);
    //print("response====>" + response.toString());
    var data = VerifyReferralCodeModel.fromJson(response);
    if (response != null) {
      if (data.status == true) {
        setState(() {
          loadingApply = false;
          checkReferral = true;
          DesignConfig.toast("Referral code applied");
        });
      } else {
        setState(() {
          loadingApply = false;
          DesignConfig.toast("Referral code invalid");
        });
      }
    } else {
      // Handle error
      setState(() {
        loadingApply = false;
        DesignConfig.toast("Referral code invalid..");
      });
    }
  }
}
