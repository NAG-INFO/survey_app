import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../apiservice/network_provider.dart';
import '../../../navigations/route_navigation.dart';
import '../../../utils/globals.dart';

class SearchSurveyController extends GetxController with WidgetsBindingObserver{


  final List<String> reasons = [
    reasonRefusedToSpeak.tr,
    reasonNotAvailable.tr,
    reasonWrongOrDuplicate.tr,
    reasonTechnicalIssue.tr,
    reasonOther.tr,
  ];
  ScrollController scrollController = ScrollController();

  final Map<int, String?> selectedReasons = {};
  final TextEditingController explanationController = TextEditingController();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);
  }
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  Future<void> callPause() async {
    Map<String, dynamic> requestBody =  HashMap();
    requestBody.putIfAbsent("survey_response_id", () => surveyResponseId);
    requestBody.putIfAbsent("reason", () => explanationController.text);
    NetworkProvider().pauseApi(
        requestBody: requestBody,
        onSuccess: (data){
        if (data != null) {
          surveyResponseId = null;
          Get.offAllNamed(RouteName.DASHBOARD_ROUTE);
        }
       },
        onError: (error){

       });
  }
}
