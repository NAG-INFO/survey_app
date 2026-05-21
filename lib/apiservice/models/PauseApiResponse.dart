class ReasonUpdateResponse {
  int? success;
  String? msg;
  SurveyData? data;

  ReasonUpdateResponse({this.success, this.msg, this.data});

  ReasonUpdateResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    msg = json['msg'];
    data = json['data'] != null ? SurveyData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['success'] = success;
    data['msg'] = msg;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class SurveyData {
  int? id;
  int? surveyId;
  int? respondentId;
  int? surveyorId;
  String? startTime;
  String? endTime;
  dynamic sectionId;
  int? questionId;
  String? answerText;
  String? latitude;
  String? longitude;
  String? reason;
  String? createdAt;
  String? updatedAt;
  int? isFlagged;

  SurveyData({
    this.id,
    this.surveyId,
    this.respondentId,
    this.surveyorId,
    this.startTime,
    this.endTime,
    this.sectionId,
    this.questionId,
    this.answerText,
    this.latitude,
    this.longitude,
    this.reason,
    this.createdAt,
    this.updatedAt,
    this.isFlagged,
  });

  SurveyData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    surveyId = json['survey_id'];
    respondentId = json['respondent_id'];
    surveyorId = json['surveyor_id'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    sectionId = json['section_id'];
    questionId = json['question_id'];
    answerText = json['answer_text'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    reason = json['reason'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    isFlagged = json['is_flagged'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['survey_id'] = surveyId;
    data['respondent_id'] = respondentId;
    data['surveyor_id'] = surveyorId;
    data['start_time'] = startTime;
    data['end_time'] = endTime;
    data['section_id'] = sectionId;
    data['question_id'] = questionId;
    data['answer_text'] = answerText;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['reason'] = reason;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['is_flagged'] = isFlagged;
    return data;
  }
}
