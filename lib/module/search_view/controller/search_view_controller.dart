import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:survey_app/apiservice/models/search_survey_response.dart';
import 'package:survey_app/apiservice/network_provider.dart';
import 'package:survey_app/utils/globals.dart';

class SearchViewController extends GetxController {
  var searchText;
  var selectedZone = '';
  var selectedState = '';
  var selectedConstituency = '';
  var selectedConstituencyZone = '';
  States? selectedStateObject;
  Zones? selectedZoneObject;
  Constituencies? selectedConstituencyObject;
  Divisions? selectedDivisionObject;
  bool isApiLoaded = false;
  SearchSurveyResponse searchSurveyResponseData = SearchSurveyResponse();
  dynamic surveyId;
  TextEditingController SearchTextController = TextEditingController(text: searchString);
@override
  void onInit() {
  if (Get.arguments != null) {
    if (Get.arguments["survey_id"] != null) {
      surveyId = Get.arguments["survey_id"];
    }
  }
  getSearchSurveyData();
  super.onInit();
  }
  void onSearch() {
    // Handle search logic here
    print('Searching for: $searchText');
    print('Zone: $selectedZone');
    print('Constituency: $selectedConstituency');
    print('Constituency Zone: $selectedConstituencyZone');
  }

  getSearchSurveyData() {
    NetworkProvider().getSearchSurveyData(
        onError: (error){
          isApiLoaded = true;
          update();
        },onSuccess: (data) {
          searchSurveyResponseData = data;
          isApiLoaded = true;
          update();
    });
  }
}
