class GetFirebaseTokenModel {
  bool? status;
  String? firebaseToken;


  GetFirebaseTokenModel({this.status, this.firebaseToken});

  GetFirebaseTokenModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    firebaseToken = json['firebase_token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['firebase_token'] = this.firebaseToken;
    return data;
  }
}
