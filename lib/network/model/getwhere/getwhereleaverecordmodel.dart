class GetWhereLeaveRecord {
  String? LEAV_ID;
  String? LEAV_TT;
  String? LEAV_LEAVE_FOR;
  String? LEAV_LEAVE_DATE;
  String? LEAV_DESC;
  String? LEAV_STUDENT;
  String? LEAV_REQUEST_DATE;

  GetWhereLeaveRecord({this.LEAV_ID, this.LEAV_TT, this.LEAV_LEAVE_FOR, this.LEAV_LEAVE_DATE, this.LEAV_DESC, this.LEAV_STUDENT, this.LEAV_REQUEST_DATE});

  GetWhereLeaveRecord.fromJson(Map<String, dynamic> json) {
    LEAV_ID = json['LEAV_ID'];
    LEAV_TT = json['LEAV_TT'];
    LEAV_LEAVE_FOR = json['LEAV_LEAVE_FOR'];
    LEAV_LEAVE_DATE = json['LEAV_LEAVE_DATE'];
    LEAV_DESC = json['LEAV_DESC'];
    LEAV_STUDENT = json['LEAV_STUDENT'];
    LEAV_REQUEST_DATE = json['LEAV_REQUEST_DATE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LEAV_ID'] = this.LEAV_ID;
    data['LEAV_TT'] = this.LEAV_TT;
    data['LEAV_LEAVE_FOR'] = this.LEAV_LEAVE_FOR;
    data['LEAV_LEAVE_DATE'] = this.LEAV_LEAVE_DATE;
    data['LEAV_DESC'] = this.LEAV_DESC;
    data['LEAV_STUDENT'] = this.LEAV_STUDENT;
    data['LEAV_REQUEST_DATE'] = this.LEAV_REQUEST_DATE;
    return data;
  }
}
