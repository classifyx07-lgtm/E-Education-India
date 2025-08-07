import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rainboweduzone/common/custom_text.dart';
import 'package:rainboweduzone/network/model/profilebranch/ProfileBranchModel.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../common/app_colors.dart';
import '../../../common/custom_ui.dart';
import '../../../common/prefmanager.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/commonmodel/CommonModel.dart';
import '../../../network/model/getstudentmodel/GetStudentDataModel.dart';
import '../../../network/model/updateprofileimage/UpdateProfileImage.dart';
import '../../../styles/design.dart';
import 'package:http_parser/http_parser.dart';

class KYCScreen extends StatefulWidget {
  const KYCScreen({super.key});

  @override
  State<KYCScreen> createState() => _KYCScreenState();
}

class _KYCScreenState extends State<KYCScreen> {
  TextEditingController bankCtrl = TextEditingController();
  TextEditingController accountCtrl = TextEditingController();
  TextEditingController ifscCtrl = TextEditingController();
  TextEditingController holderCtrl = TextEditingController();
  TextEditingController upiCtrl = TextEditingController();

  List<ProfileBranchModel> getWhereProfile = [];
  // List<Bank> bankKycDetails = [];
  List<Bank> items = [];
  bool loading = false;
  File? _image;

  /// _pickImage using ImagePicker library
  Future<void> _pickImage(ImageSource source) async {
    final pickedFile =
        await ImagePicker().pickImage(source: source, imageQuality: 30);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
      profileImageUpdateApi(_image!);
    } else {
      print('No image selected.');
    }
  }

  @override
  void initState() {
    getStudentDataApi();
    super.initState();
  }

  void profileImageUpdateApi(File image) async {
    String fileName = image.path.split('/').last;
    {
      var formData = FormData.fromMap({
        "image": await MultipartFile.fromFile(image.path,
            filename: fileName, contentType: MediaType("image", "png")),
      });

      Apis.multipartApi(formData, Constants.updateStudentProfileImageUrl,
          (UpdateProfileImage modelSuccess) {
        //Navigator.pop(context);
        if (modelSuccess.status == true) {
          PrefManager.saveStringValue(
              Constants.profileImage, modelSuccess.fileUrl.toString());
          DesignConfig.toast(modelSuccess.message!);
        } else {
          DesignConfig.toast(modelSuccess.message!);
        }
      });
    }
  }

  void kycDetailsApi() async {
    Map<String, dynamic> map = {
      "bank_name": bankCtrl.text.toString(),
      "account_number": accountCtrl.text.toString(),
      "bank_ifsc": ifscCtrl.text.toString(),
      "holder_name": holderCtrl.text.toString(),
      "upi": upiCtrl.text.toString(),
    };
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
    final response =
        await Apis.postWithToken(Constants.bankKycrl, fields, context);
    var res = CommonModel.fromJson(response);
    if (res.status == true) {
      //await PrefManager.setUserDataLogin(res);
      setState(() {
        loading = false;
        DesignConfig.toast(res.message.toString());
      });
    } else {
      setState(() {
        loading = false;
        DesignConfig.toast(res.message.toString());
      });

      // Handle error
    }
  }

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
        var bankKycDetails= res.bank!;
        bankCtrl.text = bankKycDetails.bankName ?? "";
        accountCtrl.text = bankKycDetails.accountNumber ?? "";
        ifscCtrl.text = bankKycDetails.ifscCode ?? "";
        holderCtrl.text = bankKycDetails.holderName ?? "";
        upiCtrl.text = bankKycDetails.upi ?? "";
        /*bankKycDetails = res.bank!;
        for (int i = 0; i < bankKycDetails.length; i++) {
          bankCtrl.text = bankKycDetails[i].bankName ?? "";
          accountCtrl.text = bankKycDetails[i].accountNumber ?? "";
          ifscCtrl.text = bankKycDetails[i].ifscCode ?? "";
          holderCtrl.text = bankKycDetails[i].holderName ?? "";
          upiCtrl.text = bankKycDetails[i].upi ?? "";
        }*/
      });
    } else {
      setState(() {
        loading = false;
        //DesignConfig.toast("Som");
      });

      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: colorBg,
        appBar: DesignConfig.appBar2(context, double.infinity, 'KYC'),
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
                    CustomText(
                      text:
                          'Note: KYC Details can be updated only once and if you need to change please send a request through mail',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: Colors.red,
                    ),
                    Center(
                      child: InkWell(
                        onTap: (){
                          openEmail();
                        },
                        child: CustomText(
                          text: 'Click here',
                          align: TextAlign.center,
                          linethrough: TextDecoration.underline,
                          lineThroughColor: Colors.red,
                          fontWeight: FontWeight.w500,
                          fontSize: 14.px,
                          color: Colors.red,
                        ),
                      ),
                    ),
                    DesignConfig.space(h: 10),
                    CustomText(
                      text: 'Bank Name',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customerEditBox('labelText', bankCtrl,
                        TextInputType.text, false, TextInputAction.next),
                    DesignConfig.space(h: 15),
                    CustomText(
                      text: 'Account No.',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customerEditBox('labelText', accountCtrl,
                        TextInputType.number, false, TextInputAction.next),
                    DesignConfig.space(h: 15),
                    CustomText(
                      text: 'IFSC Code',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customerEditBox('labelText', ifscCtrl,
                        TextInputType.text, false, TextInputAction.done),
                    DesignConfig.space(h: 10),
                    CustomText(
                      text: 'Holder Name',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customerEditBox('labelText', holderCtrl,
                        TextInputType.text, false, TextInputAction.next),
                    DesignConfig.space(h: 10),
                    CustomText(
                      text: 'UPI :',
                      fontWeight: FontWeight.w500,
                      fontSize: 14.px,
                      color: blackColor,
                    ),
                    DesignConfig.space(h: 10),
                    CustomUi.customerEditBox('labelText', upiCtrl,
                        TextInputType.text, false, TextInputAction.next),
                    DesignConfig.space(h: 10),
                    Center(
                        child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: CustomUi.primaryButton('Update', () {
                        /// validation
                        kycDetailsApi();
                      }, 10, primaryColor, whiteColor, 16.px, FontWeight.w600),
                    )),
                  ],
                ),
              ),
            )
          ]),
        ));
  }

  void openEmail() async {
    try {
      await launchUrl(emailLaunchUri);
    } catch (e) {
      //print'Could not launch $emailLaunchUri: $e');
    }
  }

  Uri get emailLaunchUri {
    return Uri(
      scheme: 'mailto',
      path: "rainboweduzone.fzd@gmail.com",
      query: encodeQueryParameters(<String, String>{
        'subject': 'Rainboweduzone',
      }),
    );
  }
  String? encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((MapEntry<String, String> e) =>
    '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }
}
