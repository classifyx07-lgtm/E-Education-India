class GetWhereStudent {
  String? sTUDID;
  String? sTUDTT;
  String? sTUDNAME;
  String? sTUDCLASS;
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
  String? STUD_PARENT_ID;

  GetWhereStudent(
      {this.sTUDID,
      this.sTUDTT,
      this.sTUDNAME,
      this.sTUDCLASS,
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
      this.STUD_PARENT_ID});

  GetWhereStudent.fromJson(Map<String, dynamic> json) {
    sTUDID = json['STUD_ID'];
    sTUDTT = json['STUD_TT'];
    sTUDNAME = json['STUD_NAME'];
    sTUDCLASS = json['STUD_CLASS'];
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
    STUD_PARENT_ID = json['STUD_PARENT_ID	'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['STUD_ID'] = this.sTUDID;
    data['STUD_TT'] = this.sTUDTT;
    data['STUD_NAME'] = this.sTUDNAME;
    data['STUD_CLASS'] = this.sTUDCLASS;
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
    data['STUD_PARENT_ID'] = this.STUD_PARENT_ID;
    return data;
  }
}
