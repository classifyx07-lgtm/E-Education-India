class GetWhereTerm {
  String? tERMID;
  String? tERMTT;
  String? tERMNAME;

  GetWhereTerm({this.tERMID, this.tERMTT, this.tERMNAME});

  GetWhereTerm.fromJson(Map<String, dynamic> json) {
    tERMID = json['TERM_ID'];
    tERMTT = json['TERM_TT'];
    tERMNAME = json['TERM_NAME'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['TERM_ID'] = this.tERMID;
    data['TERM_TT'] = this.tERMTT;
    data['TERM_NAME'] = this.tERMNAME;
    return data;
  }
}
