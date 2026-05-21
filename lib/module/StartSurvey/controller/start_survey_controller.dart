import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:location/location.dart';
import 'package:survey_app/apiservice/network_provider.dart';
import 'package:survey_app/module/LocationVerification/controller/location_verification_controller.dart';
import 'package:survey_app/utils/globals.dart';

import '../../../apiservice/models/start_survey_error_model.dart';
import '../../../navigations/route_navigation.dart';
import 'package:survey_app/utils/globals.dart';

class StartSurveyController extends GetxController with WidgetsBindingObserver{

  bool isAgreed = false;

  final List<String> checklistItems = [
    instruction1.tr,
    instruction2.tr,
    instruction3.tr,
    instruction4.tr,
    instruction5.tr,
    instruction6.tr,
    instruction7.tr,
    instruction8.tr,
    instruction9.tr
  ];
  dynamic surveyId;
  dynamic respondentId;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);
  }
  @override
  void onInit() {
    isAgreed = false;
    if (Get.arguments != null) {
      if (Get.arguments['survey_id'] != null) {
        surveyId = Get.arguments['survey_id'];
      }
      if (Get.arguments['respondent_id'] != null) {
        respondentId = Get.arguments['respondent_id'];
      }
    }
    super.onInit();
  }
  @override
  void onClose() {
    //
    super.onClose();
  }

  startSurveyApiCall() {
    Map<String,dynamic> requestBody = {
      "survey_id": surveyId.toString(),
      "respondent_id": respondentId.toString(),
      "gps_location":null
    };
    NetworkProvider().startSurvey(requestBody: requestBody,
        onSuccess: (data){
      StartSurveyResponseModel startSurveyResponseModel = data;
      if(startSurveyResponseModel.success == 1){
        Get.delete<LocationVerificationController>();
        surveyResponseId = startSurveyResponseModel.data!.id;
        Get.toNamed(RouteName.LOCATION_VERIFICATION);
      }
    },onError: (error){

    });
  }


}
Future<bool> checkLocationAccess() async {
  Location location = Location();
  bool serviceEnabled = await location.serviceEnabled();
  if (!serviceEnabled) {
    serviceEnabled = await location.requestService();
    if (!serviceEnabled) {
      return false;
    }
  }

  PermissionStatus permissionGranted = await location.hasPermission();
  if (permissionGranted == PermissionStatus.denied || permissionGranted == PermissionStatus.deniedForever ) {
    permissionGranted = await location.requestPermission();

    if (permissionGranted != PermissionStatus.granted) {
      print("Location permission not granted");
      return false;
    }
  }

  return true; // Location access is granted and service is enabled
}
