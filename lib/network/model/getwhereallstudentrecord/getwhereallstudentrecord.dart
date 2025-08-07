class GetAllStudentRecord {
  String? sTUDID;
  String? sTUDTT;
  String? sTUDNAME;
  String? sTUDCLASS;
  String? sTUDADDRESS;
  String? sTUDMOBILENUMBER;
  String? sTUDFATHERNAME;
  String? sTUDMOTHERNAME;
  String? sTUDGENDER;
  String? sTUDSTUDENTPHOTO;
  String? sTUDADMISSIONDATE;
  String? sTUDDOB;
  String? sTUDBLOODGROUP;
  String? sTUDGUARDIANQUALIFICATION;
  String? sTUDDISTRICT;
  String? sTUDSTATE;
  String? sTUDFATHERMOBILE;
  String? sTUDMOTHERMOBILE;
  String? sTUDSESSION;
  String? sTUDPASSWORD;
  String? sTUDPARENTID;
  String? aDMISSIONBY;
  String? cLASID;
  String? cLASTT;
  String? cLASNAME;
  String? gENDID;
  String? gENDTT;
  String? gENDNAME;
  String? bILLID;
  String? bILLTT;
  String? bILLNAME;

  GetAllStudentRecord(
      {this.sTUDID,
        this.sTUDTT,
        this.sTUDNAME,
        this.sTUDCLASS,
        this.sTUDADDRESS,
        this.sTUDMOBILENUMBER,
        this.sTUDFATHERNAME,
        this.sTUDMOTHERNAME,
        this.sTUDGENDER,
        this.sTUDSTUDENTPHOTO,
        this.sTUDADMISSIONDATE,
        this.sTUDDOB,
        this.sTUDBLOODGROUP,
        this.sTUDGUARDIANQUALIFICATION,
        this.sTUDDISTRICT,
        this.sTUDSTATE,
        this.sTUDFATHERMOBILE,
        this.sTUDMOTHERMOBILE,
        this.sTUDSESSION,
        this.sTUDPASSWORD,
        this.sTUDPARENTID,
        this.aDMISSIONBY,
        this.cLASID,
        this.cLASTT,
        this.cLASNAME,
        this.gENDID,
        this.gENDTT,
        this.gENDNAME,
        this.bILLID,
        this.bILLTT,
        this.bILLNAME});

  GetAllStudentRecord.fromJson(Map<String, dynamic> json) {
    sTUDID = json['STUD_ID'];
    sTUDTT = json['STUD_TT'];
    sTUDNAME = json['STUD_NAME'];
    sTUDCLASS = json['STUD_CLASS'];
    sTUDADDRESS = json['STUD_ADDRESS'];
    sTUDMOBILENUMBER = json['STUD_MOBILE_NUMBER'];
    sTUDFATHERNAME = json['STUD_FATHER_NAME'];
    sTUDMOTHERNAME = json['STUD_MOTHER_NAME'];
    sTUDGENDER = json['STUD_GENDER'];
    sTUDSTUDENTPHOTO = json['STUD_STUDENT_PHOTO'];
    sTUDADMISSIONDATE = json['STUD_ADMISSION_DATE'];
    sTUDDOB = json['STUD_DOB'];
    sTUDBLOODGROUP = json['STUD_BLOOD_GROUP'];
    sTUDGUARDIANQUALIFICATION = json['STUD_GUARDIAN_QUALIFICATION'];
    sTUDDISTRICT = json['STUD_DISTRICT'];
    sTUDSTATE = json['STUD_STATE'];
    sTUDFATHERMOBILE = json['STUD_FATHER_MOBILE'];
    sTUDMOTHERMOBILE = json['STUD_MOTHER_MOBILE'];
    sTUDSESSION = json['STUD_SESSION'];
    sTUDPASSWORD = json['STUD_PASSWORD'];
    sTUDPARENTID = json['STUD_PARENT_ID'];
    aDMISSIONBY = json['ADMISSION_BY'];
    cLASID = json['CLAS_ID'];
    cLASTT = json['CLAS_TT'];
    cLASNAME = json['CLAS_NAME'];
    gENDID = json['GEND_ID'];
    gENDTT = json['GEND_TT'];
    gENDNAME = json['GEND_NAME'];
    bILLID = json['BILL_ID'];
    bILLTT = json['BILL_TT'];
    bILLNAME = json['BILL_NAME'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['STUD_ID'] = this.sTUDID;
    data['STUD_TT'] = this.sTUDTT;
    data['STUD_NAME'] = this.sTUDNAME;
    data['STUD_CLASS'] = this.sTUDCLASS;
    data['STUD_ADDRESS'] = this.sTUDADDRESS;
    data['STUD_MOBILE_NUMBER'] = this.sTUDMOBILENUMBER;
    data['STUD_FATHER_NAME'] = this.sTUDFATHERNAME;
    data['STUD_MOTHER_NAME'] = this.sTUDMOTHERNAME;
    data['STUD_GENDER'] = this.sTUDGENDER;
    data['STUD_STUDENT_PHOTO'] = this.sTUDSTUDENTPHOTO;
    data['STUD_ADMISSION_DATE'] = this.sTUDADMISSIONDATE;
    data['STUD_DOB'] = this.sTUDDOB;
    data['STUD_BLOOD_GROUP'] = this.sTUDBLOODGROUP;
    data['STUD_GUARDIAN_QUALIFICATION'] = this.sTUDGUARDIANQUALIFICATION;
    data['STUD_DISTRICT'] = this.sTUDDISTRICT;
    data['STUD_STATE'] = this.sTUDSTATE;
    data['STUD_FATHER_MOBILE'] = this.sTUDFATHERMOBILE;
    data['STUD_MOTHER_MOBILE'] = this.sTUDMOTHERMOBILE;
    data['STUD_SESSION'] = this.sTUDSESSION;
    data['STUD_PASSWORD'] = this.sTUDPASSWORD;
    data['STUD_PARENT_ID'] = this.sTUDPARENTID;
    data['ADMISSION_BY'] = this.aDMISSIONBY;
    data['CLAS_ID'] = this.cLASID;
    data['CLAS_TT'] = this.cLASTT;
    data['CLAS_NAME'] = this.cLASNAME;
    data['GEND_ID'] = this.gENDID;
    data['GEND_TT'] = this.gENDTT;
    data['GEND_NAME'] = this.gENDNAME;
    data['BILL_ID'] = this.bILLID;
    data['BILL_TT'] = this.bILLTT;
    data['BILL_NAME'] = this.bILLNAME;
    return data;
  }
}
