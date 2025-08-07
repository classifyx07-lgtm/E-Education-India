class UpdateFirebaseTokenModel {
  bool? status;
  String? firebaseToken;
  String? message;

  UpdateFirebaseTokenModel({this.status, this.firebaseToken, this.message});

  UpdateFirebaseTokenModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    firebaseToken = json['firebase_token'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['firebase_token'] = this.firebaseToken;
    data['message'] = this.message;
    return data;
  }
}
