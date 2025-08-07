import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:rainboweduzone/common/custom_text.dart';
import 'package:rainboweduzone/network/UrlFactory.dart';
import 'package:rainboweduzone/network/model/getstudentmodel/GetStudentDataModel.dart';
import 'package:rainboweduzone/network/model/profilebranch/ProfileBranchModel.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:http_parser/http_parser.dart';

import '../../../common/app_colors.dart';
import '../../../common/custom_ui.dart';
import '../../../common/prefmanager.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/commonmodel/CommonModel.dart';
import '../../../network/model/updateprofileimage/UpdateProfileImage.dart';
import '../../../styles/design.dart';

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class ProfilePage extends StatefulWidget {

  bool? back;
  ProfilePage({super.key,this.back = true});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController dobController = TextEditingController();


  final Map<String, TextEditingController> controllers = {
    "name": TextEditingController(),
    "mobile": TextEditingController(),
    "email": TextEditingController(),
    "father_name": TextEditingController(),
    "mother_name": TextEditingController(),
    "dob": TextEditingController(),
    "gender": TextEditingController(),
    "aadhar": TextEditingController(),
    "pincode": TextEditingController(),
    "city_id": TextEditingController(),
    "state_id": TextEditingController(),
    "address": TextEditingController(),
    "alt_mobile": TextEditingController(), // optional
  };


  List<ProfileBranchModel> getWhereProfile = [];
  bool loading = false;
  File? _image;
  var profileImage = "";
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
              fetchProfileData();
              DesignConfig.toast(modelSuccess.message!);
            } else {
              DesignConfig.toast(modelSuccess.message!);
            }
          });
    }
  }

  @override
  void initState() {
    fetchProfileData();
    // getStudentDataApi();
    fetchStates();
    super.initState();
  }

  Widget bottomSheetSelector() {
    return Container(
      height: 150.0,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        children: [
          const Text(
            "Choose photo",
            style: TextStyle(fontSize: 20.0),
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton.icon(
                icon: const Icon(Icons.camera, color: primaryColor),
                onPressed: () {
                  _pickImage(ImageSource.camera);
                  Navigator.pop(context);
                },
                label: const Text(
                  "Camera",
                  style: TextStyle(color: Colors.black),
                ),
              ),
              TextButton.icon(
                icon: const Icon(Icons.image, color: primaryColor),
                onPressed: () {
                  _pickImage(ImageSource.gallery);
                  Navigator.pop(context);
                },
                label: const Text(
                  "Gallery",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Future<void> updateProfile() async {
    final Map<String, String> body = {
      for (var key in controllers.keys) key: controllers[key]!.text,
    };
    var headers = await UrlFactory.getDefaultHeadersToken();

    final response = await http.post(
      Uri.parse(UrlFactory.getBaseUrl()+Constants.profile),


      headers: headers,
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final jsonMap = jsonDecode(response.body);
      var updateProfile = UpdateProfile.fromJson(jsonMap);
      if(updateProfile.status == true){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Profile updated successfully")),
        );
      }else{
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${updateProfile.message}")),
        );
      }


    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: ${response.statusCode}")),
      );
    }
  }
  // Constants.getStudentDetailsUrl,
  Future<void> fetchProfileData() async {
    var headers = await UrlFactory.getDefaultHeadersToken();

    final response = await http.post(
      Uri.parse( UrlFactory.getBaseUrl()+Constants.getStudentDetailsUrl),
      headers: headers,
    );

    if (response.statusCode == 200) {
      print(response.body);
      final data = json.decode(response.body);
      final profile = data['student'] ?? {};

      profile.forEach((key, value) async{
        if (controllers.containsKey(key)) {
          controllers[key]!.text = value?.toString() ?? '';
        }
        profileImage = profile['profile'];
        if (profile.containsKey('state_id')) {

          String stateId = profile['state_id'].toString();
          if(stateId =="0"){

          }else{
            controllers['state_id']!.text = stateId;

            selectedState = states.firstWhere(
                  (state) => state.sTATEID == stateId,
              orElse: () => SData(),
            );
            await fetchCities(stateId);
          }
        }

        if (profile.containsKey('city_id') && profile.containsKey('city_id') != "0") {
          String cityId = profile['city_id'].toString();
          if(cityId =="0"){

          }else {
            controllers['city_id']!.text = cityId;

            selectedCity = cities.firstWhere(
                  (city) => city.dISTRICTID == cityId,
              orElse: () => City(),
            );
          }
        }


        // if (profile.containsKey('city_id')) {
        //   selectedCityId = profile['city_id'].toString();
        //   controllers['city_id']!.text = selectedCityId!;
        // }

      });
    } else {
      print("Failed to fetch profile data");
    }
  }
  void getStudentDataApi() async {
    Map<String, dynamic> map = {};
    Map<String, String> fields =
    map.map((key, value) => MapEntry(key, value.toString()));
    final response = await Apis.postWithToken(
        Constants.getStudentDetailsUrl, fields, context);
    print(response);
    print("Status Code");

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final profile = data['data'] ?? {};
      profile.forEach((key, value) {
        if (controllers.containsKey(key)) {
          controllers[key]!.text = value?.toString() ?? '';
        }
      });
    } else {
      setState(() {
        loading = false;
        //DesignConfig.toast("Som");
      });

      // Handle error
    }
  }


  List<City> cities = [];
  City? selectedCity;
  List<SData> states = [];
  SData? selectedState;


  Future<void> fetchStates() async {
    var headers = await UrlFactory.getDefaultHeadersToken();

    final response = await http.get(
      Uri.parse( "https://api.eeducationindia.in/open/states"),
      headers: headers,
    );
print(response.body);
    if (response.statusCode == 200) {
      print("stete3");

      final stateData = StateData.fromJson(json.decode(response.body));
      print("stete2");
      setState(() {
        print("stete1");
        print(stateData.data);
        states = stateData.data ?? [];
      });
     }
    }

  Future<void> fetchCities(String stateId) async {
    var headers = await UrlFactory.getDefaultHeadersToken();
print("https://api.eeducationindia.in/open/city/$stateId");
    final response = await http.get(Uri.parse("https://api.eeducationindia.in/open/city/$stateId"),
    headers: headers
    );

    if (response.statusCode == 200) {
      final cityData = CityData.fromJson(json.decode(response.body));
      setState(() {
        cities = cityData.data ?? [];
      });
    }
  }
  Widget buildStateDropdown() {
    return DropdownButtonFormField<SData>(
      value: selectedState,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: "State",
        filled: true,
        fillColor: whiteColor,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
      items: states.map((state) {
        return DropdownMenuItem<SData>(
          value: state,
          child: Text(state.sTATENAME ?? ''),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          selectedState = value;
          controllers['state_id']!.text = value?.sTATEID ?? '';
          selectedCity = null;

          controllers['city_id']!.text = '';
        });
        if (value?.sTATEID != null) {
          print("fatch City");
          setState(() {
            cities.clear();
          });
          fetchCities(value!.sTATEID!);
        }
      },
    );
  }

  Widget buildCityDropdown() {
    return DropdownButtonFormField<City>(
      value: selectedCity,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: "City",
        filled: true,
        fillColor: whiteColor,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
      items: cities.map((city) {
        return DropdownMenuItem<City>(
          value: city,
          child: Text(city.dISTRICTNAME ?? ''),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          selectedCity = value;
          controllers['city_id']!.text = value?.dISTRICTID ?? '';
        });
      },
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBg,
      appBar:
      widget.back ==true?
      DesignConfig.appBar(context, double.infinity, "My Profile"):DesignConfig.appBarwithoutback(context, double.infinity, "Profile"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Center(
                child: Stack(children: [
                  Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(60),
                        color: primaryColor),
                    child:
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50), // adjust as needed

                      child: CachedNetworkImage(
                        imageUrl: profileImage,
                        height: 100,
                        width:  100,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Center(child: CircularProgressIndicator()),
                        errorWidget: (context, url, error) =>
                            Image.network(
                                                    "https://cdn-icons-png.flaticon.com/512/5951/5951752.png",
                                                    height:  100,

                                                    width:  100,
                                                    fit: BoxFit.contain,
                                                  ),
                      ),
                    )

                    // CircleAvatar(
                    //   foregroundImage:
                    //
                    //   // NetworkImage(profileImage),
                    //   radius: 55,
                    // ),
                  ),
                  Positioned(
                    left: 85,
                    top: 80,
                    child: InkWell(
                      onTap: () {
                        showModalBottomSheet(
                            context: context,
                            builder: (builder) => bottomSheetSelector());
                      },
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            color: whiteColor, shape: BoxShape.circle),
                        child: SvgPicture.asset(
                          color: blackColor,
                          DesignConfig.setSvgPath("cam"),
                          height: 16,
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
              customText("Name"),
              buildField("Name", "name"),
              customText("Mobile"),
              buildField("Mobile", "mobile"),
              customText("Email"),
              buildField("Email", "email"),
              customText("Father Name"),
              buildField("Father Name", "father_name"),
              customText("Mother Name"),
              buildField("Mother Name", "mother_name"),
              customText("DOB (dd/MM/yyyy)"),
              buildField("DOB", "dob"),
              customText("Gender"),
              buildField("Gender", "gender"),
              customText("Aadhar"),
              buildField("Aadhar", "aadhar"),
              customText("Pincode"),
              buildField("Pincode", "pincode"),
              customText("City"),
              buildStateDropdown(),
              SizedBox(height: 16),
              customText("State ID"),
              buildCityDropdown(),

              customText("Address"),
              buildField("Address", "address"),
              customText("Alt Mobile (Optional)"),
              buildField("Alt Mobile (Optional)", "alt_mobile", optional: true),
              Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: CustomUi.primaryButton('Update', () {
                      /// validation
                      if (_formKey.currentState!.validate()) {
                        updateProfile();
                      }
                    }, 10, primaryColor, whiteColor, 16.px, FontWeight.w600),
                  )),

            ],
          ),
        ),
      ),
    );
  }

Widget customText(text){
    return
      Padding(
        padding: const EdgeInsets.only(bottom:10 ),
        child: CustomText(
          text: text,
          fontWeight: FontWeight.w500,
          fontSize: 14.px,
          color: blackColor,
        ),
      );

}

  Widget buildField(String label, String key, {bool optional = false}) {
    return customerEditBox(
      label,
      controllers[key]!,
      TextInputType.text,
      true,
      TextInputAction.next,
    );
  }
  static Widget customerEditBox(
      String labelText,
      TextEditingController controller,
      TextInputType textInputType,
      bool editable,
      TextInputAction? textInputAction,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteColor,
        boxShadow: [
          BoxShadow(
            color: greyColor.withOpacity(0.2),
            offset: Offset(0.0, 1.0),
            blurRadius: 6.0,
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: textInputType,
        textInputAction: textInputAction,
        readOnly: !editable,
        decoration: InputDecoration(
          // labelText: labelText,
          contentPadding: const EdgeInsets.only(left: 15),
          border: InputBorder.none,
        ),
        validator: (val) {
          if (!editable && (val == null || val.isEmpty)) {
            return 'Required';
          }
          return null;
        },
      ),
    );
  }
}


class StateData {
  List<SData>? data;

  StateData({this.data});

  StateData.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <SData>[];
      json['data'].forEach((v) {
        data!.add(new SData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SData {
  String? sTATEID;
  String? sTATENAME;
  String? cOUNTRYID;

  SData({this.sTATEID, this.sTATENAME, this.cOUNTRYID});

  SData.fromJson(Map<String, dynamic> json) {
    sTATEID = json['STATE_ID'];
    sTATENAME = json['STATE_NAME'];
    cOUNTRYID = json['COUNTRY_ID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['STATE_ID'] = this.sTATEID;
    data['STATE_NAME'] = this.sTATENAME;
    data['COUNTRY_ID'] = this.cOUNTRYID;
    return data;
  }
}


class CityData {
  List<City>? data;

  CityData({this.data});

  factory CityData.fromJson(Map<String, dynamic> json) {
    return CityData(
      data: json['data'] != null
          ? List<City>.from(json['data'].map((x) => City.fromJson(x)))
          : [],
    );
  }
}

class City {
  String? dISTRICTID;
  String? dISTRICTNAME;
  String? sTATEID;

  City({this.dISTRICTID, this.dISTRICTNAME, this.sTATEID});

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      dISTRICTID: json['DISTRICT_ID'],
      dISTRICTNAME: json['DISTRICT_NAME'],
      sTATEID: json['STATE_ID'],
    );
  }

  Map<String, dynamic> toJson() => {
    'DISTRICT_ID': dISTRICTID,
    'DISTRICT_NAME': dISTRICTNAME,
    'STATE_ID': sTATEID,
  };
}


class UpdateProfile {
  bool? status;
  String? message;

  UpdateProfile({this.status, this.message});

  UpdateProfile.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;

    return data;
  }
}


