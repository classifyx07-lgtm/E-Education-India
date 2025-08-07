class UpdateProfileImage {
  bool? status;
  String? message;
  String? fileUrl;

  UpdateProfileImage({this.status, this.message, this.fileUrl});

  UpdateProfileImage.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    fileUrl = json['file_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['file_url'] = this.fileUrl;
    return data;
  }
}
