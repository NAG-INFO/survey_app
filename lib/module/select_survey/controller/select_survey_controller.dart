import 'dart:collection';

import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:survey_app/apiservice/models/select_survey_response.dart';
import 'package:survey_app/apiservice/network_provider.dart';

class SurveySelectionController extends GetxController {
  selectSurveyResponse selectSurveyResponseData =selectSurveyResponse();
  bool isApiLoaded = false;
  final List<SurveyOption> surveyOptions = [
    SurveyOption(
        id: 1,
        name: "TN Election Analysis Survey Phase 1"
    ),
    SurveyOption(
        id: 2,
        name: "TN Analysis Survey Phase 2"
    ),
    SurveyOption(
        id: 3,
        name: "Model Sample Survey"
    ),
  ];

  Rx<SurveyOption?> selectedSurvey = Rx<SurveyOption?>(null);

  @override
  void onInit() {
    super.onInit();
    getSurveyList();
  }

  void getSurveyList () {
      Map<String, dynamic> queryParams() {
        Map<String, dynamic> queryMap = HashMap();
        queryMap.putIfAbsent("limit", () => 10);
        queryMap.putIfAbsent("page", () => 0);
        return queryMap;
      }
    NetworkProvider().getSurveyList(
        onError:(error){
          isApiLoaded = true;
          update();
        } ,
        onSuccess:(data){
          selectSurveyResponseData =data;
          isApiLoaded = true;
          update();

    }, queryParams: queryParams() );
  }
}

class SurveyOption {
  final int id;
  final String name;

  SurveyOption({required this.id, required this.name});
}
