class CommonPagesModel {
  bool? status;
  List<CommonPagesData>? data;

  CommonPagesModel({this.status, this.data});

  CommonPagesModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <CommonPagesData>[];
      json['data'].forEach((v) {
        data!.add(new CommonPagesData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CommonPagesData {
  String? pageName;
  String? slug;
  String? html;

  CommonPagesData({this.pageName, this.slug, this.html});

  CommonPagesData.fromJson(Map<String, dynamic> json) {
    pageName = json['page_name'];
    slug = json['slug'];
    html = json['html'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page_name'] = this.pageName;
    data['slug'] = this.slug;
    data['html'] = this.html;
    return data;
  }
}
