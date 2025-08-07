class GetWherePrivacy {
  String? tERMID;
  String? tERMTT;
  String? tERMNAME;

  GetWherePrivacy({this.tERMID, this.tERMTT, this.tERMNAME});

  GetWherePrivacy.fromJson(Map<String, dynamic> json) {
    tERMID = json['PRIV_ID'];
    tERMTT = json['PRIV_TT'];
    tERMNAME = json['PRIV_NAME'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PRIV_ID'] = this.tERMID;
    data['PRIV_TT'] = this.tERMTT;
    data['PRIV_NAME'] = this.tERMNAME;
    return data;
  }
}
