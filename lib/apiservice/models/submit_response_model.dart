class SubmitResponse {
  int? surveyResponseContainerId;
  List<Responses>? responses;

  SubmitResponse({this.surveyResponseContainerId, this.responses});

  SubmitResponse.fromJson(Map<String, dynamic> json) {
    surveyResponseContainerId = json['survey_response_container_id'];
    if (json['responses'] != null) {
      responses = <Responses>[];
      json['responses'].forEach((v) {
        responses!.add(new Responses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['survey_response_container_id'] = this.surveyResponseContainerId;
    if (this.responses != null) {
      data['responses'] = this.responses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Responses {
  int? questionId;
  int? sectionId;
  String? answer;

  Responses({this.questionId, this.sectionId, this.answer});

  Responses.fromJson(Map<String, dynamic> json) {
    questionId = json['question_id'];
    sectionId = json['section_id'];
    answer = json['answer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['question_id'] = this.questionId;
    data['section_id'] = this.sectionId;
    data['answer'] = this.answer;
    return data;
  }
}

class SubmitSurveyRequest {
  final int surveyResponseId;
  final String latitude;
  final String longitude;
  final Map<String, SectionResponse> responses;

  SubmitSurveyRequest({
    required this.surveyResponseId,
    required this.latitude,
    required this.longitude,
    required this.responses,
  });

  Map<String, dynamic> toJson() {
    return {
      "survey_response_id": surveyResponseId,
      "latitude": latitude,
      "longitude": longitude,
      "responses": responses.map((key, value) => MapEntry(key, value.toJson())),
    };
  }
}

class SectionResponse {
  final String startTime;
  final String endTime;
  final List<QuestionResponse> questions;

  SectionResponse({
    required this.startTime,
    required this.endTime,
    required this.questions,
  });

  Map<String, dynamic> toJson() {
    return {
      "start_time": startTime,
      "end_time": endTime,
      "questions": questions.map((q) => q.toJson()).toList(),
    };
  }
}

class QuestionResponse {
  final int questionId;
  final String answerText;
  final List<SubQuestionResponse>? subQuestions;

  QuestionResponse({
    required this.questionId,
    required this.answerText,
    this.subQuestions,
  });

  Map<String, dynamic> toJson() {
    return {
      "question_id": questionId,
      "answer_text": answerText,
      if (subQuestions != null)
        "sub_questions": subQuestions!.map((s) => s.toJson()).toList(),
    };
  }
}

class SubQuestionResponse {
  final int questionId;
  final String answerText;
  final List<SubQuestionResponse>? subQuestions;

  SubQuestionResponse({
    required this.questionId,
    required this.answerText,
    this.subQuestions,
  });

  Map<String, dynamic> toJson() {
    return {
      "question_id": questionId,
      "answer_text": answerText,
      "sub_questions" : subQuestions
    };
  }
}
