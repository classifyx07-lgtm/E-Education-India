class GetWhereHomework {
  String? HOME_ID;
  String? HOME_TT;
  String? HOME_NAME;
  String? HOME_STUDENT;
  String? HOME_DESC;
  String? HOME_IMAGE;
  String? HOME_DOC_TYPE;

  GetWhereHomework({this.HOME_ID, this.HOME_TT, this.HOME_NAME, this.HOME_STUDENT, this.HOME_DESC, this.HOME_IMAGE, this.HOME_DOC_TYPE});

  GetWhereHomework.fromJson(Map<String, dynamic> json) {
    HOME_ID = json['HOME_ID'];
    HOME_TT = json['HOME_TT'];
    HOME_NAME = json['HOME_NAME'];
    HOME_STUDENT = json['HOME_STUDENT'];
    HOME_DESC = json['HOME_DESC'];
    HOME_IMAGE = json['HOME_IMAGE'];
    HOME_DOC_TYPE = json['HOME_DOC_TYPE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['HOME_ID'] = this.HOME_ID;
    data['HOME_TT'] = this.HOME_TT;
    data['HOME_STUDENT'] = this.HOME_STUDENT;
    data['HOME_DESC'] = this.HOME_DESC;
    data['HOME_IMAGE'] = this.HOME_IMAGE;
    data['HOME_DOC_TYPE'] = this.HOME_DOC_TYPE;
    return data;
  }
}
