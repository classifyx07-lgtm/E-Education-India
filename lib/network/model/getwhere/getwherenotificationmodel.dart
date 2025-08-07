class GetWhereNotification {
  String? notificationId;
  String? notificationTT;
  String? notificationTitle;
  String? notificationDesc;
  String? notificationImpDoc;
  String? NOTI_DOC_TYPE;

  GetWhereNotification({
    this.notificationId,
    this.notificationTT,
    this.notificationTitle,
    this.notificationDesc,
    this.notificationImpDoc,
    this.NOTI_DOC_TYPE,
  });

  GetWhereNotification.fromJson(Map<String, dynamic> json) {
    notificationId = json['NOTI_ID'];
    notificationTT = json['NOTI_TT'];
    notificationTitle = json['NOTI_TITLE'];
    notificationDesc = json['NOTI_DESC'];
    notificationImpDoc = json['NOTI_IMP_DOC'];
    NOTI_DOC_TYPE = json['NOTI_DOC_TYPE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['NOTI_ID'] = this.notificationId;
    data['NOTI_TT'] = this.notificationTT;
    data['NOTI_TITLE'] = this.notificationTitle;
    data['NOTI_DESC'] = this.notificationDesc;
    data['NOTI_IMP_DOC'] = this.notificationImpDoc;
    data['NOTI_DOC_TYPE'] = this.NOTI_DOC_TYPE;
    return data;
  }
}
