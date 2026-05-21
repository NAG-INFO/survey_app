class selectSurveyResponse {
  int? success;
  String? msg;
  List<Surveys>? surveys;

  selectSurveyResponse({this.success, this.msg, this.surveys});

  selectSurveyResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    msg = json['msg'];
    if (json['surveys'] != null) {
      surveys = <Surveys>[];
      json['surveys'].forEach((v) {
        surveys!.add(new Surveys.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['msg'] = this.msg;
    if (this.surveys != null) {
      data['surveys'] = this.surveys!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Surveys {
  int? id;
  String? title;
  String? description;
  int? status;
  String? createdAt;
  String? updatedAt;

  Surveys(
      {this.id,
        this.title,
        this.description,
        this.status,
        this.createdAt,
        this.updatedAt});

  Surveys.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
