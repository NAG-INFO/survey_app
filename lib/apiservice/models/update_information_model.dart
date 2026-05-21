class UpdateInformationResponse {
  int? success;
  String? msg;
  Data? data;

  UpdateInformationResponse({this.success, this.msg, this.data});

  UpdateInformationResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    msg = json['msg'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['msg'] = this.msg;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? name;
  String? relationName;
  String? gender;
  String? epicNumber;
  String? level;
  int? levelId;
  String? assemblyConstituency;
  String? assemblyConstituencyNumber;
  String? area;
  String? state;
  String? description;
  int? status;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.name,
        this.relationName,
        this.gender,
        this.epicNumber,
        this.level,
        this.levelId,
        this.assemblyConstituency,
        this.assemblyConstituencyNumber,
        this.area,
        this.state,
        this.description,
        this.status,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    relationName = json['relation_name'];
    gender = json['gender'];
    epicNumber = json['epic_number'];
    level = json['level'];
    levelId = json['level_id'];
    assemblyConstituency = json['assembly_constituency'];
    assemblyConstituencyNumber = json['assembly_constituency_number'];
    area = json['area'];
    state = json['state'];
    description = json['description'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['relation_name'] = this.relationName;
    data['gender'] = this.gender;
    data['epic_number'] = this.epicNumber;
    data['level'] = this.level;
    data['level_id'] = this.levelId;
    data['assembly_constituency'] = this.assemblyConstituency;
    data['assembly_constituency_number'] = this.assemblyConstituencyNumber;
    data['area'] = this.area;
    data['state'] = this.state;
    data['description'] = this.description;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class ConstituencyResponse {
  int? success;
  String? msg;
  Divisions? divisions;

  ConstituencyResponse({this.success, this.msg, this.divisions});

  ConstituencyResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    msg = json['msg'];
    divisions = json['divisions'] != null
        ? new Divisions.fromJson(json['divisions'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['msg'] = this.msg;
    if (this.divisions != null) {
      data['divisions'] = this.divisions!.toJson();
    }
    return data;
  }
}

class Divisions {
  String? s1;
  String? s2;
  String? s3;

  Divisions({this.s1, this.s2, this.s3});

  Divisions.fromJson(Map<String, dynamic> json) {
    s1 = json['1'];
    s2 = json['2'];
    s3 = json['3'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['1'] = this.s1;
    data['2'] = this.s2;
    data['3'] = this.s3;
    return data;
  }
}

