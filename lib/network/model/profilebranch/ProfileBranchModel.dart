class ProfileBranchModel {
  String? bRANCHID;
  var fIRMID;
  String? bRANCHNAME;
  var bRANCHCODE;
  var bRANCHADDRESS;
  var bRANCHSTATE;
  var bRANCHCITY;
  String? bRANCHCONTACT;
  var bRANCHALTCONTACT;
  String? bRANCHPHONE;
  var bRANCHEMAIL;
  var bRANCHTARGET;
  var bRANCHCREATED;
  String? bRANCHTT;
  String? bRANCHUSERNAME;
  String? bRANCHPASSWORD;
  String? bRANCHSTATUS;
  String? cOMPANYHRMTYPE;
  var pARENTID;
  var pARENTTYPE;
  var sPONSERID;
  var uPPERID;
  var bRANCHPANNO;
  var bRANCHBANKNAME;
  var bANKACCNO;
  var iFSCCODE;
  var aDHARNO;
  var sPONSERNAME;
  var sHOPNAME;
  var sHOPID;
  var fATHERNAME;
  String? pLANPURCHASE;
  var sTARTDATE;
  String? pLANID;
  String? bRANCHPHOTO;
  String? bRANCHCURRENTTOKEN;
  String? bRANCHAUTHTOKEN;
  String? bRANDENDPOINT;
  String? bRANDENCODING;
  String? bRANCVIEWPASSWORD;
  String? tOTALCHILDS;
  String? cHILDID;

  ProfileBranchModel(
      {this.bRANCHID,
        this.fIRMID,
        this.bRANCHNAME,
        this.bRANCHCODE,
        this.bRANCHADDRESS,
        this.bRANCHSTATE,
        this.bRANCHCITY,
        this.bRANCHCONTACT,
        this.bRANCHALTCONTACT,
        this.bRANCHPHONE,
        this.bRANCHEMAIL,
        this.bRANCHTARGET,
        this.bRANCHCREATED,
        this.bRANCHTT,
        this.bRANCHUSERNAME,
        this.bRANCHPASSWORD,
        this.bRANCHSTATUS,
        this.cOMPANYHRMTYPE,
        this.pARENTID,
        this.pARENTTYPE,
        this.sPONSERID,
        this.uPPERID,
        this.bRANCHPANNO,
        this.bRANCHBANKNAME,
        this.bANKACCNO,
        this.iFSCCODE,
        this.aDHARNO,
        this.sPONSERNAME,
        this.sHOPNAME,
        this.sHOPID,
        this.fATHERNAME,
        this.pLANPURCHASE,
        this.sTARTDATE,
        this.pLANID,
        this.bRANCHPHOTO,
        this.bRANCHCURRENTTOKEN,
        this.bRANCHAUTHTOKEN,
        this.bRANDENDPOINT,
        this.bRANDENCODING,
        this.bRANCVIEWPASSWORD,
        this.tOTALCHILDS,
        this.cHILDID});

  ProfileBranchModel.fromJson(Map<String, dynamic> json) {
    bRANCHID = json['BRANCH_ID'];
    fIRMID = json['FIRM_ID'];
    bRANCHNAME = json['BRANCH_NAME'];
    bRANCHCODE = json['BRANCH_CODE'];
    bRANCHADDRESS = json['BRANCH_ADDRESS'];
    bRANCHSTATE = json['BRANCH_STATE'];
    bRANCHCITY = json['BRANCH_CITY'];
    bRANCHCONTACT = json['BRANCH_CONTACT'];
    bRANCHALTCONTACT = json['BRANCH_ALT_CONTACT'];
    bRANCHPHONE = json['BRANCH_PHONE'];
    bRANCHEMAIL = json['BRANCH_EMAIL'];
    bRANCHTARGET = json['BRANCH_TARGET'];
    bRANCHCREATED = json['BRANCH_CREATED'];
    bRANCHTT = json['BRANCH_TT'];
    bRANCHUSERNAME = json['BRANCH_USERNAME'];
    bRANCHPASSWORD = json['BRANCH_PASSWORD'];
    bRANCHSTATUS = json['BRANCH_STATUS'];
    cOMPANYHRMTYPE = json['COMPANY_HRM_TYPE'];
    pARENTID = json['PARENT_ID'];
    pARENTTYPE = json['PARENT_TYPE'];
    sPONSERID = json['SPONSER_ID'];
    uPPERID = json['UPPER_ID'];
    bRANCHPANNO = json['BRANCH_PAN_NO'];
    bRANCHBANKNAME = json['BRANCH_BANK_NAME'];
    bANKACCNO = json['BANK_ACC_NO'];
    iFSCCODE = json['IFSC_CODE'];
    aDHARNO = json['ADHAR_NO'];
    sPONSERNAME = json['SPONSER_NAME'];
    sHOPNAME = json['SHOP_NAME'];
    sHOPID = json['SHOP_ID'];
    fATHERNAME = json['FATHER_NAME'];
    pLANPURCHASE = json['PLAN_PURCHASE'];
    sTARTDATE = json['START_DATE'];
    pLANID = json['PLAN_ID'];
    bRANCHPHOTO = json['BRANCH_PHOTO'];
    bRANCHCURRENTTOKEN = json['BRANCH_CURRENT_TOKEN'];
    bRANCHAUTHTOKEN = json['BRANCH_AUTH_TOKEN'];
    bRANDENDPOINT = json['BRAND_END_POINT'];
    bRANDENCODING = json['BRAND_ENCODING'];
    bRANCVIEWPASSWORD = json['BRANC_VIEW_PASSWORD'];
    tOTALCHILDS = json['TOTAL_CHILDS'];
    cHILDID = json['CHILD_ID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['BRANCH_ID'] = this.bRANCHID;
    data['FIRM_ID'] = this.fIRMID;
    data['BRANCH_NAME'] = this.bRANCHNAME;
    data['BRANCH_CODE'] = this.bRANCHCODE;
    data['BRANCH_ADDRESS'] = this.bRANCHADDRESS;
    data['BRANCH_STATE'] = this.bRANCHSTATE;
    data['BRANCH_CITY'] = this.bRANCHCITY;
    data['BRANCH_CONTACT'] = this.bRANCHCONTACT;
    data['BRANCH_ALT_CONTACT'] = this.bRANCHALTCONTACT;
    data['BRANCH_PHONE'] = this.bRANCHPHONE;
    data['BRANCH_EMAIL'] = this.bRANCHEMAIL;
    data['BRANCH_TARGET'] = this.bRANCHTARGET;
    data['BRANCH_CREATED'] = this.bRANCHCREATED;
    data['BRANCH_TT'] = this.bRANCHTT;
    data['BRANCH_USERNAME'] = this.bRANCHUSERNAME;
    data['BRANCH_PASSWORD'] = this.bRANCHPASSWORD;
    data['BRANCH_STATUS'] = this.bRANCHSTATUS;
    data['COMPANY_HRM_TYPE'] = this.cOMPANYHRMTYPE;
    data['PARENT_ID'] = this.pARENTID;
    data['PARENT_TYPE'] = this.pARENTTYPE;
    data['SPONSER_ID'] = this.sPONSERID;
    data['UPPER_ID'] = this.uPPERID;
    data['BRANCH_PAN_NO'] = this.bRANCHPANNO;
    data['BRANCH_BANK_NAME'] = this.bRANCHBANKNAME;
    data['BANK_ACC_NO'] = this.bANKACCNO;
    data['IFSC_CODE'] = this.iFSCCODE;
    data['ADHAR_NO'] = this.aDHARNO;
    data['SPONSER_NAME'] = this.sPONSERNAME;
    data['SHOP_NAME'] = this.sHOPNAME;
    data['SHOP_ID'] = this.sHOPID;
    data['FATHER_NAME'] = this.fATHERNAME;
    data['PLAN_PURCHASE'] = this.pLANPURCHASE;
    data['START_DATE'] = this.sTARTDATE;
    data['PLAN_ID'] = this.pLANID;
    data['BRANCH_PHOTO'] = this.bRANCHPHOTO;
    data['BRANCH_CURRENT_TOKEN'] = this.bRANCHCURRENTTOKEN;
    data['BRANCH_AUTH_TOKEN'] = this.bRANCHAUTHTOKEN;
    data['BRAND_END_POINT'] = this.bRANDENDPOINT;
    data['BRAND_ENCODING'] = this.bRANDENCODING;
    data['BRANC_VIEW_PASSWORD'] = this.bRANCVIEWPASSWORD;
    data['TOTAL_CHILDS'] = this.tOTALCHILDS;
    data['CHILD_ID'] = this.cHILDID;
    return data;
  }
}
