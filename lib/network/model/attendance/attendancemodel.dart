class AttendanceModel {
  String? sTLID;
  String? sTLTT;
  String? sTLATTDATE;
  String? sTLSTUDENTID;
  String? sTLCLASS;
  String? sTLSTATUS;
  String? sTLMESSAGE;
  String? STL_OUT;
  String? STL_IN;

  AttendanceModel({
    this.sTLID,
    this.sTLTT,
    this.sTLATTDATE,
    this.sTLSTUDENTID,
    this.sTLCLASS,
    this.sTLSTATUS,
    this.sTLMESSAGE,
    this.STL_OUT,
    this.STL_IN,
  });

  AttendanceModel.fromJson(Map<String, dynamic> json) {
    sTLID = json['STL_ID'];
    sTLTT = json['STL_TT'];
    sTLATTDATE = json['STL_ATT_DATE'];
    sTLSTUDENTID = json['STL_STUDENT_ID'];
    sTLCLASS = json['STL_CLASS'];
    sTLSTATUS = json['STL_STATUS'];
    sTLMESSAGE = json['STL_MESSAGE'];
    STL_OUT = json['STL_OUT'];
    STL_IN = json['STL_IN'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['STL_ID'] = this.sTLID;
    data['STL_TT'] = this.sTLTT;
    data['STL_ATT_DATE'] = this.sTLATTDATE;
    data['STL_STUDENT_ID'] = this.sTLSTUDENTID;
    data['STL_CLASS'] = this.sTLCLASS;
    data['STL_STATUS'] = this.sTLSTATUS;
    data['STL_MESSAGE'] = this.sTLMESSAGE;
    data['STL_OUT'] = this.STL_OUT;
    data['STL_IN'] = this.STL_IN;
    return data;
  }
}
