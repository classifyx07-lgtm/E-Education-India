class GetWhereProgressReport {
  String? PROG_ID;
  String? PROG_TT;
  String? PROG_NAME;
  String? PROG_STUDENT;
  String? PROG_DESC;
  String? PROG_IMAGE;
  String? PROG_DOC_TYPE;
  String? PROG_IMOGE;
  String? IMOG_IMAGE;

  GetWhereProgressReport(
      {this.PROG_ID,
      this.PROG_TT,
      this.PROG_NAME,
      this.PROG_STUDENT,
      this.PROG_DESC,
      this.PROG_IMAGE,
      this.PROG_DOC_TYPE,
      this.PROG_IMOGE,
      this.IMOG_IMAGE,
      });

  GetWhereProgressReport.fromJson(Map<String, dynamic> json) {
    PROG_ID = json['PROG_ID'];
    PROG_TT = json['PROG_TT'];
    PROG_NAME = json['PROG_NAME'];
    PROG_STUDENT = json['PROG_STUDENT'];
    PROG_DESC = json['PROG_DESC'];
    PROG_IMAGE = json['PROG_IMAGE'];
    PROG_DOC_TYPE = json['PROG_DOC_TYPE'];
    PROG_IMOGE = json['PROG_IMOGE'];
    IMOG_IMAGE = json['IMOG_IMAGE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PROG_ID'] = this.PROG_ID;
    data['PROG_TT'] = this.PROG_TT;
    data['PROG_STUDENT'] = this.PROG_STUDENT;
    data['PROG_DESC'] = this.PROG_DESC;
    data['PROG_IMAGE'] = this.PROG_IMAGE;
    data['PROG_DOC_TYPE'] = this.PROG_DOC_TYPE;
    data['PROG_IMOGE'] = this.PROG_IMOGE;
    data['IMOG_IMAGE'] = this.IMOG_IMAGE;
    return data;
  }
}
