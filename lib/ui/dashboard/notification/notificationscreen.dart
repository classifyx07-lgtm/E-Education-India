import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rainboweduzone/network/model/livenotificationmodel/live_notification_model.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../common/app_colors.dart';
import '../../../common/custom_text.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../styles/design.dart';

class MainNotificationScreen extends StatefulWidget {
  const MainNotificationScreen({super.key});

  @override
  State<MainNotificationScreen> createState() => _MainNotificationScreenState();
}

class _MainNotificationScreenState extends State<MainNotificationScreen> {
  bool loading = true;

  List<LiveNotificationList> getWhereNotification = [];
  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  //List<NotificationList> notificationListData = [];

  void _onRefresh() async {
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use refreshFailed()

    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  @override
  void initState() {
    super.initState();
    liveNotificationListApi();
  }

  void liveNotificationListApi() async {
    Map<String, dynamic> map = {};
    final response =
        await Apis.get(Constants.liveNotificationListUrl, map, context);
    var data = LiveNotificationModel.fromJson(response);
    if (data.status == true) {
      setState(() {
        loading = false;
        // Assuming response is a list of items
        getWhereNotification = data.data!;
      });
    } else {
      setState(() {
        loading = false;
      });

      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBg,
      appBar: DesignConfig.appBar2(
        context,
        double.infinity,
        'Live Class',
      ),
      body: SmartRefresher(
        controller: _refreshController,
        enablePullDown: true,
        enablePullUp: false,
        header: WaterDropHeader(),
        onRefresh: _onRefresh,
        onLoading: _onLoading,
        child: (loading)
            ? Center(child: CircularProgressIndicator())
            : getWhereNotification.isEmpty
                ? Center(
                    child: Column(
                      children: [
                        Lottie.asset("assets/lottie/no_data_found.json",
                            height: 100, width: 100),
                        CustomText(
                            text: "No Data Found",
                            fontSize: 12.px,
                            color: blackColor,
                            fontWeight: FontWeight.w400),
                      ],
                    ),
                  )
                : Column(
                    children: [notificationList()],
                  ),
      ),
    );
  }

  // Helper method to format the date
  String _formatDate(String createdAt) {
    // Parse the createdAt string into DateTime
    DateTime parsedDate = DateTime.parse(createdAt);

    // Format the date as 'MMM d, yyyy' (e.g., 'Oct 7, 2024')
    return DateFormat('MMM d, yyyy').format(parsedDate);
  }

  Widget notificationList() {
    return Expanded(
      child: SizedBox(
        child: ListView.builder(
          //controller: _scrollController,
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          itemCount: getWhereNotification.length,
          itemBuilder: (context, index1) {
            return Padding(
                padding: const EdgeInsets.only(top: 5),
                child: InkWell(
                  onTap: () {
                    _launchInBrowser(
                        getWhereNotification[index1].url.toString());
                  },
                  child: Card(
                    elevation: 6,
                    color: whiteColor,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                DesignConfig.setPngPath('live_icon'),
                                height: 24,
                                width: 24,
                                fit: BoxFit.fill,
                                color: colorGreen,
                              ),
                              DesignConfig.space(w: 10),
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: getWhereNotification[index1]
                                          .title
                                          .toString(),
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14.px,
                                      color: blackColor,
                                    ),
                                    DesignConfig.space(h: 5),
                                    CustomText(
                                      text: getWhereNotification[index1]
                                          .description
                                          .toString(),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.px,
                                      color: blackColor,
                                    ),
                                  ],
                                ),
                              ),
                              //const Spacer(),
                            ],
                          ),
                          DesignConfig.space(h: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              CustomText(
                                text: getWhereNotification[index1].starttime !=
                                        null
                                    ? "Start Time: ${getWhereNotification[index1].starttime.toString()}"
                                    : "",
                                fontWeight: FontWeight.w600,
                                fontSize: 14.px,
                                color: blackColor,
                              ),
                              CustomText(
                                text: getWhereNotification[index1].endtime !=
                                        null
                                    ? "End Time: ${getWhereNotification[index1].endtime.toString()}"
                                    : "",
                                fontWeight: FontWeight.w600,
                                fontSize: 14.px,
                                color: blackColor,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ));
          },
        ),
      ),
    );
  }

  Future<void> _launchInBrowser(String url) async {
    Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

/*void deleteNotification(String notificationId) async {
    var token = await UrlFactory.getToken();

    Map<String, dynamic> map = {
      "jwtToken": token.toString(),
      "notificationId": notificationId.toString()
    };
    final response =
        await Apis.post(Constants.notificationDeleteUrl, map, context);
    var result = CommonModel.fromJson(response);
    if (result.status == true) {
      setState(() {
        //loading = false;
        DesignConfig.toast(result.message);
      });
    } else {
      setState(() {
        //loading = false;
        DesignConfig.toast(result.message);
      });
    }
  }*/
}
