import 'dart:collection';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:survey_app/apiservice/api_service.dart';
import 'package:survey_app/apiservice/models/dashboard_api_response.dart';
import 'package:survey_app/apiservice/models/login_response.dart';
import 'package:survey_app/apiservice/models/search_survey_response.dart';
import 'package:survey_app/apiservice/models/select_survey_response.dart';
import 'package:survey_app/apiservice/models/update_information_model.dart';
import 'package:survey_app/apiservice/models/user_list_response.dart';
import 'package:survey_app/utils/alert_dialog.dart';
import 'package:survey_app/utils/globals.dart';

import 'models/PauseApiResponse.dart';
import 'models/start_survey_error_model.dart';
import 'models/submit_response_model.dart';
import 'models/supervisor_access_response.dart';
class ApiConstants{
  static String  baseUrl = "https://rightpolls.mproductions.info";//"https://rightpolls.nex99.com";
  static String loginUrl = '$baseUrl/api/login';
  static String getSurveyListUrl = '$baseUrl/api/surveys?';
  static String getUserListUrl = '$baseUrl/api/respondents';
  static String startSurvey = '$baseUrl/api/start-survey';
  static String surveyQuestion = '$baseUrl/api/survey-questions';
  static String searchSurvey = '$baseUrl/api/respondents/filter';
  static String dashboardDataUrl = '$baseUrl/api/surveyor/stats';
  static String superVisorAccess = '$baseUrl/api/supervisor-access';
  static String submitResponse = '$baseUrl/api/survey/submit-response';
  static String updateInformationUrl = '$baseUrl/api/respondent/update-status';
  static String updateLocation = '$baseUrl/api/user/update-location';
  static String pauseApi = '$baseUrl/api/survey/pause';
  static String createRespondent = '$baseUrl/api/respondent/create-respondent';
  static String getUserConstituencyDivision = '$baseUrl/api/location/divisions';

  static String LAST_UPDATE_DATE = "last_update_date";
  static const IN_APP_UPDATE_COUNT = "in_app_update_count";
  static String APP_STORE_VERSION = "app_store_version";
}
class NetworkProvider {
  Future<bool> check() async {
    return InternetConnectionChecker().hasConnection;
  }
  Map<String, dynamic> headerMap() {
    Map<String, dynamic> queryMap = HashMap();
    queryMap.putIfAbsent( 'Authorization', () =>'Bearer ${globalLoginresponse.token}');
    queryMap.putIfAbsent('Content-Type',  () =>"application/json");
    queryMap.putIfAbsent('Accept', () => "application/json");
    return queryMap;
  }
  Future<void> validateLoginDetails({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError, required Map<String, dynamic> requestbody,
  }) async {
    if (await check()) {
      NetworkRequest(apiUrl: ApiConstants.loginUrl,requestBody: requestbody).post(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              loginResponseModel responseModel = loginResponseModel.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(responseModel);
            } catch (e) {
              print("error occured $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }

  Future<void> getSurveyList({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError, required Map<String, dynamic> queryParams,
  }) async {
    if (await check()) {
      NetworkRequest(apiUrl: ApiConstants.getSurveyListUrl,
          queryParams: queryParams,
       headerMap: headerMap()).get(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              selectSurveyResponse responseModel = selectSurveyResponse.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(responseModel);
            } catch (e) {
              print("errorma $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }

  Future<void> getUserList({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError, required Map<String, dynamic> requestBody,
  }) async {
    if (await check()) {
      NetworkRequest(apiUrl: ApiConstants.getUserListUrl,
          requestBody: requestBody,
          headerMap: headerMap()).post(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              UserListResponse responseModel = UserListResponse.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(responseModel);
            } catch (e) {
              print("error occured $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }


  Future<void> startSurvey({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError, required Map<String, dynamic> requestBody,
  }) async {
    if (await check()) {
      NetworkRequest(apiUrl: ApiConstants.startSurvey,
          requestBody: requestBody,
          headerMap: headerMap()).post(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              StartSurveyResponseModel startSurveyErrorModel = StartSurveyResponseModel.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(startSurveyErrorModel);
            } catch (e) {
              print("errorma $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }
  Future<void> submitResponse({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
    required SubmitSurveyRequest? requestBody,
  }) async {
    if (await check()) {
      NetworkRequest(apiUrl: ApiConstants.submitResponse,
          requestBody: requestBody,
          headerMap: headerMap()).post(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              SubmitResponse submitResponse = SubmitResponse.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(submitResponse);
            } catch (e) {
              print("errorma $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }

  Future<void> getSurveyQuestion({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
    // required Map<String, dynamic> queryParams,
  }) async {
    if (await check()) {
      Map<String, dynamic> queryMap = <String, dynamic>{};
      queryMap.putIfAbsent("survey_id", () => "1");
      queryMap.putIfAbsent("respondent_id", () => "1");
      NetworkRequest(apiUrl: ApiConstants.surveyQuestion,
          queryParams: queryMap,
          headerMap: headerMap()).get(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              getQuestionResponseModel responseModel = getQuestionResponseModel.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(responseModel);
            } catch (e) {
              print("errorma $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }
  Future<void> getSupervisorAccessApi({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
    // required Map<String, dynamic> queryParams,
  }) async {
    if (await check()) {
      Map<String, dynamic> queryMap = <String, dynamic>{};
      NetworkRequest(apiUrl: ApiConstants.superVisorAccess,
          queryParams: queryMap,
          headerMap: headerMap()).get(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              SupervisorAccessResponse responseModel = SupervisorAccessResponse.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(responseModel);
            } catch (e) {
              print("errorma $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }
  Future<void> getSearchSurveyData({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
    // required Map<String, dynamic> queryParams,
  }) async {
    if (await check()) {
      NetworkRequest(apiUrl: ApiConstants.searchSurvey,
          headerMap: headerMap()).get(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              SearchSurveyResponse responseModel = SearchSurveyResponse.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(responseModel);
            } catch (e) {
              print("error occured $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }
  Future<void> getDashboardDetails({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
    Map<String, dynamic>? queryParams,
  }) async {
    if (await check()) {
      NetworkRequest(
          apiUrl: ApiConstants.dashboardDataUrl,
          queryParams: queryParams,
          headerMap: headerMap()).get(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              GetDashboardDetails responseModel = GetDashboardDetails.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(responseModel);
            } catch (e) {
              print("error occured $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }
  Future<void> updateInformation({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
    required Map<String, dynamic>? requestBody,
  }) async {
    if (await check()) {
      NetworkRequest(apiUrl: ApiConstants.updateInformationUrl,
          requestBody: requestBody,
          headerMap: headerMap()).post(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              UpdateInformationResponse updateInformationResponse = UpdateInformationResponse.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(updateInformationResponse);
            } catch (e) {
              print("errorma $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }
  // Pause
  Future<void> pauseApi({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
    required Map<String, dynamic>? requestBody,
  }) async {
    if (await check()) {
      NetworkRequest(apiUrl: ApiConstants.pauseApi,
          requestBody: requestBody,
          headerMap: headerMap()).post(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              ReasonUpdateResponse reasonUpdateResponse = ReasonUpdateResponse.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(reasonUpdateResponse);
            } catch (e) {
              print("errorma $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }

  Future<void> updateLocation({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
    required Map<String, dynamic>? requestBody,
  }) async {
    if (await check()) {
      NetworkRequest(apiUrl: ApiConstants.updateLocation,
          requestBody: requestBody,
          headerMap: headerMap()).post(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              UpdateInformationResponse updateInformationResponse = UpdateInformationResponse.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(updateInformationResponse);
            } catch (e) {
              print("errorma $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }

  Future<void> createRespondent({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
    required Map<String, dynamic>? requestBody,
  }) async {
    if (await check()) {
      NetworkRequest(apiUrl: ApiConstants.createRespondent,
          requestBody: requestBody,
          headerMap: headerMap()).post(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              CreateRespondentResponse updateInformationResponse = CreateRespondentResponse.fromJson(json.decode(data.toString()) as Map<String, dynamic>);
              onSuccess!(updateInformationResponse);
            } catch (e) {
              print("errorma $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }

  Future<void> getUserConstituencyDivision({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
    required Map<String, dynamic> queryParams,
  }) async {
    if (await check()) {
      NetworkRequest(apiUrl: ApiConstants.getUserConstituencyDivision,
          requestBody: queryParams,
          headerMap: headerMap()).post(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              Map<dynamic, dynamic> responseData = {};
              responseData = Map<dynamic, dynamic>.from(json.decode(data.toString()));
              onSuccess!(responseData["divisions"]);
            } catch (e) {
              print("error occured $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }

  Future<void> getUserConstituency({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
    // required Map<String, dynamic> queryParams,
  }) async {
    if (await check()) {
      NetworkRequest(apiUrl: ApiConstants.getUserConstituencyDivision,
          headerMap: headerMap()).post(
          beforeSend: () => {if (beforeSend != null) beforeSend()},
          onSuccess: (data) {
            try {
              Map<dynamic, dynamic> responseData = {};
              responseData = Map<dynamic, dynamic>.from(json.decode(data.toString()));
              onSuccess!(responseData["divisions"]);
            } catch (e) {
              print("error occured $e");
            }
          },
          onError: (error) {
            onError!(error);
          });
    } else {
      showNetworkAlert(Get.context!);
    }
  }

  showNetworkAlert(BuildContext context) async {
    CustomAlert(
      context,
      titleText: TitleText(
          name: "OOPS! NO Network Connection",
          semantics: "",
          key: ''),
      contentText: ContentText(
          name: "Please check your network connection",
          semantics: "",
          key: ''),
      okButton: OKButton(
          name: "",
          semantics: "",
          action: () {
            Get.back();
          },
          key: ''),
      valKey: '',
    );
  }
}

class CreateRespondentResponse {
  int? success;
  String? msg;
  int? respondentId;

  CreateRespondentResponse({this.success, this.msg, this.respondentId});

  CreateRespondentResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    msg = json['msg'];
    respondentId = json['respondent_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['msg'] = this.msg;
    data['respondent_id'] = this.respondentId;
    return data;
  }
}
