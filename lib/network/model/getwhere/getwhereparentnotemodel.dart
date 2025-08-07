class GetWhereParentNote {
  String? PARE_ID;
  String? PARE_TT;
  String? PARE_NAME;
  String? PARE_IMAGE;
  String? PARE_DESC;
  String? PARE_STUDENT;
  String? PARE_DOC_TYPE;

  GetWhereParentNote({this.PARE_ID, this.PARE_TT, this.PARE_NAME,this.PARE_IMAGE, this.PARE_DESC, this.PARE_STUDENT,this.PARE_DOC_TYPE});

  GetWhereParentNote.fromJson(Map<String, dynamic> json) {
    PARE_ID = json['PARE_ID'];
    PARE_TT = json['PARE_TT'];
    PARE_NAME = json['PARE_NAME'];
    PARE_IMAGE = json['PARE_IMAGE'];
    PARE_DESC = json['PARE_DESC'];
    PARE_STUDENT = json['PARE_STUDENT'];
    PARE_DOC_TYPE = json['PARE_DOC_TYPE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PARE_ID'] = this.PARE_ID;
    data['PARE_TT'] = this.PARE_TT;
    data['PARE_NAME'] = this.PARE_NAME;
    data['PARE_IMAGE'] = this.PARE_IMAGE;
    data['PARE_DESC'] = this.PARE_DESC;
    data['PARE_STUDENT'] = this.PARE_STUDENT;
    data['PARE_DOC_TYPE'] = this.PARE_DOC_TYPE;
    return data;
  }
}
