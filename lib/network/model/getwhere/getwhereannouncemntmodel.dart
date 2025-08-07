class GetWhereAnnouncement {
  String? ANNO_ID;
  String? ANNO_TT;
  String? ANNO_NAME;
  String? ANNO_DESC;
  String? ANNO_STUDENT;

  GetWhereAnnouncement({this.ANNO_ID, this.ANNO_TT, this.ANNO_NAME, this.ANNO_DESC, this.ANNO_STUDENT});

  GetWhereAnnouncement.fromJson(Map<String, dynamic> json) {
    ANNO_ID = json['ANNO_ID'];
    ANNO_TT = json['ANNO_TT'];
    ANNO_NAME = json['ANNO_NAME'];
    ANNO_DESC = json['ANNO_DESC'];
    ANNO_STUDENT = json['ANNO_STUDENT'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ANNO_ID'] = this.ANNO_ID;
    data['ANNO_TT'] = this.ANNO_TT;
    data['ANNO_NAME'] = this.ANNO_NAME;
    data['ANNO_DESC'] = this.ANNO_DESC;
    data['ANNO_STUDENT'] = this.ANNO_STUDENT;
    return data;
  }
}
