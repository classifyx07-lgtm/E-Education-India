class ProfileModel {
  String? pROFILEID;
  String? pROFILETT;
  String? oRGNAME;
  String? oRGEMAIL;
  String? oRGALTEMAIL;
  String? oRGPHONE;
  String? oRGALTPHONE;
  String? oRGADDRESS;
  String? mAPLOCATION;
  String? eMAILREDIRECTION;
  String? aPPURL;
  String? sINGLENOTICE;

  ProfileModel(
      {this.pROFILEID,
        this.pROFILETT,
        this.oRGNAME,
        this.oRGEMAIL,
        this.oRGALTEMAIL,
        this.oRGPHONE,
        this.oRGALTPHONE,
        this.oRGADDRESS,
        this.mAPLOCATION,
        this.eMAILREDIRECTION,
        this.aPPURL,
        this.sINGLENOTICE});

  ProfileModel.fromJson(Map<String, dynamic> json) {
    pROFILEID = json['PROFILE_ID'];
    pROFILETT = json['PROFILE_TT'];
    oRGNAME = json['ORG_NAME'];
    oRGEMAIL = json['ORG_EMAIL'];
    oRGALTEMAIL = json['ORG_ALT_EMAIL'];
    oRGPHONE = json['ORG_PHONE'];
    oRGALTPHONE = json['ORG_ALT_PHONE'];
    oRGADDRESS = json['ORG_ADDRESS'];
    mAPLOCATION = json['MAP_LOCATION'];
    eMAILREDIRECTION = json['EMAIL_REDIRECTION'];
    aPPURL = json['APP_URL'];
    sINGLENOTICE = json['SINGLE_NOTICE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['PROFILE_ID'] = this.pROFILEID;
    data['PROFILE_TT'] = this.pROFILETT;
    data['ORG_NAME'] = this.oRGNAME;
    data['ORG_EMAIL'] = this.oRGEMAIL;
    data['ORG_ALT_EMAIL'] = this.oRGALTEMAIL;
    data['ORG_PHONE'] = this.oRGPHONE;
    data['ORG_ALT_PHONE'] = this.oRGALTPHONE;
    data['ORG_ADDRESS'] = this.oRGADDRESS;
    data['MAP_LOCATION'] = this.mAPLOCATION;
    data['EMAIL_REDIRECTION'] = this.eMAILREDIRECTION;
    data['APP_URL'] = this.aPPURL;
    data['SINGLE_NOTICE'] = this.sINGLENOTICE;
    return data;
  }
}
