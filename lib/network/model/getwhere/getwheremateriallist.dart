class GetWhereStudyMaterial {
  String? sTUDID;
  String? sTUDTT;
  String? sTUDNAME;
  String? sTUDCLASS;
  String? sTUD_PDF;
  String? sTUD_VIDEO_URL;
  String? sTUD_DESC;
  String? sTUD_CATEGORY;

  GetWhereStudyMaterial({
    this.sTUDID,
    this.sTUDTT,
    this.sTUDNAME,
    this.sTUDCLASS,
    this.sTUD_PDF,
    this.sTUD_VIDEO_URL,
    this.sTUD_DESC,
    this.sTUD_CATEGORY,
  });

  GetWhereStudyMaterial.fromJson(Map<String, dynamic> json) {
    sTUDID = json['STUD_ID'];
    sTUDTT = json['STUD_TT'];
    sTUDNAME = json['STUD_NAME'];
    sTUDCLASS = json['STUD_CLASS'];
    sTUD_PDF = json['STUD_PDF'];
    sTUD_VIDEO_URL = json['STUD_VIDEO_URL'];
    sTUD_DESC = json['STUD_DESC'];
    sTUD_CATEGORY = json['STUD_CATEGORY'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['STUD_ID'] = this.sTUDID;
    data['STUD_TT'] = this.sTUDTT;
    data['STUD_NAME'] = this.sTUDNAME;
    data['STUD_CLASS'] = this.sTUDCLASS;
    data['STUD_PDF'] = this.sTUD_PDF;
    data['STUD_VIDEO_URL'] = this.sTUD_VIDEO_URL;
    data['STUD_DESC'] = this.sTUD_DESC;
    data['STUD_CATEGORY'] = this.sTUD_CATEGORY;

    return data;
  }
}
