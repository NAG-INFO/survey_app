class StartSurveyResponseModel {
  int? success;
  String? msg;
  Data? data;

  StartSurveyResponseModel({this.success, this.msg, this.data});

  StartSurveyResponseModel.fromJson(Map<String, dynamic> json) {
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
  String? surveyId;
  String? respondentId;
  int? surveyorId;
  String? startTime;
  Null? endTime;
  int? questionId;
  String? answerText;
  Null? latitude;
  Null? longitude;
  int? isFlagged;
  Null? reason;
  String? updatedAt;
  String? createdAt;
  int? id;

  Data(
      {this.surveyId,
        this.respondentId,
        this.surveyorId,
        this.startTime,
        this.endTime,
        this.questionId,
        this.answerText,
        this.latitude,
        this.longitude,
        this.isFlagged,
        this.reason,
        this.updatedAt,
        this.createdAt,
        this.id});

  Data.fromJson(Map<String, dynamic> json) {
    surveyId = json['survey_id'];
    respondentId = json['respondent_id'];
    surveyorId = json['surveyor_id'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    questionId = json['question_id'];
    answerText = json['answer_text'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    isFlagged = json['is_flagged'];
    reason = json['reason'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['survey_id'] = this.surveyId;
    data['respondent_id'] = this.respondentId;
    data['surveyor_id'] = this.surveyorId;
    data['start_time'] = this.startTime;
    data['end_time'] = this.endTime;
    data['question_id'] = this.questionId;
    data['answer_text'] = this.answerText;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['is_flagged'] = this.isFlagged;
    data['reason'] = this.reason;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['id'] = this.id;
    return data;
  }
}

class getQuestionResponseModel {
  int? success;
  String? msg;
  StartSurveyData? data;
  String? errors;
  getQuestionResponseModel({this.success, this.msg, this.data,this.errors});

  getQuestionResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    msg = json['msg'];
    errors = json['errors'];
    data = json['data'] != null ? new StartSurveyData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['msg'] = this.msg;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['errors'] = this.errors;
    return data;
  }
}

class StartSurveyData {
  Respondent? respondent;
  List<Sections>? sections;

  StartSurveyData({this.respondent, this.sections});

  StartSurveyData.fromJson(Map<String, dynamic> json) {
    respondent = json['respondent'] != null
        ? new Respondent.fromJson(json['respondent'])
        : null;
    if (json['sections'] != null) {
      sections = <Sections>[];
      json['sections'].forEach((v) {
        sections!.add(new Sections.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.respondent != null) {
      data['respondent'] = this.respondent!.toJson();
    }
    if (this.sections != null) {
      data['sections'] = this.sections!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Respondent {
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

  Respondent(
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
        this.updatedAt});

  Respondent.fromJson(Map<String, dynamic> json) {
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
    return data;
  }
}

class Sections {
  int? sectionId;
  String? sectionTitle;
  List<Questions>? questions;

  Sections({this.sectionId, this.sectionTitle, this.questions});

  Sections.fromJson(Map<String, dynamic> json) {
    sectionId = json['section_id'];
    sectionTitle = json['section_title'];
    if (json['questions'] != null) {
      questions = <Questions>[];
      json['questions'].forEach((v) {
        questions!.add(new Questions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['section_id'] = this.sectionId;
    data['section_title'] = this.sectionTitle;
    if (this.questions != null) {
      data['questions'] = this.questions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Questions {
  int? id;
  dynamic parentId;
  int? sectionId;
  String? questionText;
  String? questionTextTamil;
  String? questionType;
  int? isActive;
  int? createdBy;
  String? createdAt;
  String? updatedAt;
  List<Options>? options;
  List<Locations>? locations;
  int? mainQuestionId;

  Questions(
      {this.id,
        this.parentId,
        this.sectionId,
        this.questionText,
        this.questionTextTamil,
        this.questionType,
        this.isActive,
        this.createdBy,
        this.createdAt,
        this.updatedAt,
        this.options,
        this.locations,
        this.mainQuestionId
      });

  Questions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    parentId = json['parent_id'];
    sectionId = json['section_id'];
    questionText = json['question_text'];
    questionTextTamil = json['question_text_tamil'];
    questionType = json['question_type'];
    isActive = json['is_active'];
    createdBy = json['created_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(new Options.fromJson(v));
      });
    }
    if (json['locations'] != null) {
      locations = <Locations>[];
      json['locations'].forEach((v) {
        locations!.add(new Locations.fromJson(v));
      });
    }
    mainQuestionId = json['main_question_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['parent_id'] = this.parentId;
    data['section_id'] = this.sectionId;
    data['question_text'] = this.questionText;
    data['question_text_tamil'] = this.questionTextTamil;
    data['question_type'] = this.questionType;
    data['is_active'] = this.isActive;
    data['created_by'] = this.createdBy;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.options != null) {
      data['options'] = this.options!.map((v) => v.toJson()).toList();
    }
    if (this.locations != null) {
      data['locations'] = this.locations!.map((v) => v.toJson()).toList();
    }
    data['main_question_id'] = mainQuestionId;
    return data;
  }
}

class Options {
  int? id;
  int? questionId;
  String? optionText;
  String? optionTextTamil;
  dynamic optionValue;
  dynamic optionValueTamil;
  int? status;
  String? createdAt;
  String? updatedAt;
  List<SubQuestions>? subQuestions;

  Options(
      {this.id,
        this.questionId,
        this.optionText,
        this.optionTextTamil,
        this.optionValue,
        this.optionValueTamil,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.subQuestions});

  Options.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    questionId = json['question_id'];
    optionText = json['option_text'];
    optionTextTamil = json['option_text_tamil'];
    optionValue = json['option_value'];
    optionValueTamil = json['option_value_tamil'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['sub_questions_recursive'] != null) {
      subQuestions = <SubQuestions>[];
      json['sub_questions_recursive'].forEach((v) {
        subQuestions!.add(new SubQuestions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['question_id'] = this.questionId;
    data['option_text'] = this.optionText;
    data['option_text_tamil'] = this.optionTextTamil;
    data['option_value'] = this.optionValue;
    data['option_value_tamil'] = this.optionValueTamil;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.subQuestions != null) {
      data['sub_questions_recursive'] =
          this.subQuestions!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Options &&
              id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class SubQuestions {
  int? id;
  dynamic parentId;
  int? sectionId;
  String? questionText;
  String? questionTextTamil;
  String? questionType;
  int? isActive;
  int? createdBy;
  String? createdAt;
  String? updatedAt;
  Pivot? pivot;
  int? mainQuestionId;
  List<Options>? options;

  SubQuestions(
      {this.id,
        this.parentId,
        this.sectionId,
        this.questionText,
        this.questionTextTamil,
        this.questionType,
        this.isActive,
        this.createdBy,
        this.createdAt,
        this.updatedAt,
        this.pivot,
        this.mainQuestionId,
        this.options});

  SubQuestions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    parentId = json['parent_id'];
    sectionId = json['section_id'];
    questionText = json['question_text'];
    questionTextTamil = json['question_text_tamil'];
    questionType = json['question_type'];
    isActive = json['is_active'];
    createdBy = json['created_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    pivot = json['pivot'] != null ? new Pivot.fromJson(json['pivot']) : null;
    mainQuestionId = json['main_question_id'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(new Options.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['parent_id'] = this.parentId;
    data['section_id'] = this.sectionId;
    data['question_text'] = this.questionText;
    data['question_text_tamil'] = this.questionTextTamil;
    data['question_type'] = this.questionType;
    data['is_active'] = this.isActive;
    data['created_by'] = this.createdBy;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.pivot != null) {
      data['pivot'] = this.pivot!.toJson();
    }
    data['main_question_id'] = this.mainQuestionId;
    if (this.options != null) {
      data['options'] = this.options!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Options &&
              runtimeType == other.runtimeType &&
              id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class Pivot {
  int? optionId;
  int? questionId;

  Pivot({this.optionId, this.questionId});

  Pivot.fromJson(Map<String, dynamic> json) {
    optionId = json['option_id'];
    questionId = json['question_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['option_id'] = this.optionId;
    data['question_id'] = this.questionId;
    return data;
  }
}

class Locations {
  int? id;
  Null? sectionId;
  int? questionId;
  String? level;
  String? levelIds;
  int? status;
  String? createdAt;
  String? updatedAt;

  Locations(
      {this.id,
        this.sectionId,
        this.questionId,
        this.level,
        this.levelIds,
        this.status,
        this.createdAt,
        this.updatedAt});

  Locations.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sectionId = json['section_id'];
    questionId = json['question_id'];
    level = json['level'];
    levelIds = json['level_ids'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['section_id'] = this.sectionId;
    data['question_id'] = this.questionId;
    data['level'] = this.level;
    data['level_ids'] = this.levelIds;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
