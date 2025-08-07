class StudyMaterial {
  bool? status;
  List<StudyMaterialList>? data;

  StudyMaterial({this.status, this.data});

  StudyMaterial.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <StudyMaterialList>[];
      json['data'].forEach((v) {
        data!.add(new StudyMaterialList.fromJson(v));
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

class StudyMaterialList {
  String? materialId;
  String? file;
  String? type;
  String? isDemo;
  String? title;
  String? description;
  String? url;
  String? videoId;
  String? youtubeUrl;

  StudyMaterialList(
      {this.materialId,
        this.file,
        this.type,
        this.isDemo,
        this.title,
        this.description,
        this.url,
        this.videoId,
        this.youtubeUrl});

  StudyMaterialList.fromJson(Map<String, dynamic> json) {
    materialId = json['material_id'];
    file = json['file'];
    type = json['type'];
    isDemo = json['isDemo'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    videoId = json['videoId'];
    youtubeUrl = json['youtube_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['material_id'] = this.materialId;
    data['file'] = this.file;
    data['type'] = this.type;
    data['isDemo'] = this.isDemo;
    data['title'] = this.title;
    data['description'] = this.description;
    data['url'] = this.url;
    data['videoId'] = this.videoId;
    data['youtube_url'] = this.youtubeUrl;
    return data;
  }
}
