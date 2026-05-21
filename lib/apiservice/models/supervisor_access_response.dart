class SupervisorAccessResponse {
  int? success;
  String? msg;
  List<Data>? data;

  SupervisorAccessResponse({this.success, this.msg, this.data});

  SupervisorAccessResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    msg = json['msg'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['msg'] = this.msg;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  int? userId;
  dynamic parentId;
  String? level;
  String? levelIds;
  int? userType;
  int? status;
  String? createdAt;
  String? updatedAt;
  List<String>? levelNames;
  User? user;
  dynamic latestSurveyResponse;

  Data(
      {this.id,
        this.userId,
        this.parentId,
        this.level,
        this.levelIds,
        this.userType,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.levelNames,
        this.user,
        this.latestSurveyResponse});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    parentId = json['parent_id'] ?? 0;
    level = json['level'];
    levelIds = json['level_ids'];
    userType = json['user_type'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    levelNames = json['level_names'].cast<String>();
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    latestSurveyResponse = json['latest_survey_response'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['parent_id'] = this.parentId;
    data['level'] = this.level;
    data['level_ids'] = this.levelIds;
    data['user_type'] = this.userType;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['level_names'] = this.levelNames;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['latest_survey_response'] = this.latestSurveyResponse;
    return data;
  }
}

class User {
  int? id;
  String? name;
  dynamic email;
  String? phone;
  String? address;
  String? district;
  String? latitude;
  String? longitude;

  User(
      {this.id,
        this.name,
        this.email,
        this.phone,
        this.address,
        this.district,
        this.latitude,
        this.longitude});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    address = json['address'];
    district = json['district'];
    latitude = json['latitude'];
    longitude = json['longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['address'] = this.address;
    data['district'] = this.district;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    return data;
  }
}
