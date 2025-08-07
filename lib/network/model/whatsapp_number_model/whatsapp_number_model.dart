class WhatsAppNumberModel {
  bool? status;
  String? whatsappNo;

  WhatsAppNumberModel({this.status, this.whatsappNo});

  WhatsAppNumberModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    whatsappNo = json['whatsapp_no'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['whatsapp_no'] = this.whatsappNo;
    return data;
  }
}
