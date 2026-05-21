class UserListResponse {
  int? success;
  String? msg;
  List<Respondents>? respondents;

  UserListResponse({this.success, this.msg, this.respondents});

  UserListResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    msg = json['msg'];
    if (json['respondents'] != null) {
      respondents = <Respondents>[];
      json['respondents'].forEach((v) {
        respondents!.add(new Respondents.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['msg'] = this.msg;
    if (this.respondents != null) {
      data['respondents'] = this.respondents!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Respondents {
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
  int? status;
  String? createdAt;
  String? updatedAt;
  bool? isStatusUpdated;
  String? description;

  Respondents(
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
        this.status,
        this.createdAt,
        this.updatedAt,
        this.isStatusUpdated,
        this.description
      });

  Respondents.fromJson(Map<String, dynamic> json) {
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
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    description = json['description'];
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
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['description'] = this.description;
    return data;
  }
}
