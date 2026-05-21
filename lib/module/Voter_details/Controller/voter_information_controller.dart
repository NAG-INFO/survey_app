

import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:survey_app/apiservice/models/update_information_model.dart';
import 'package:survey_app/apiservice/models/user_list_response.dart';
import 'package:survey_app/apiservice/network_provider.dart';
import 'package:survey_app/module/user_list/controller/user_list_controller.dart';
import 'package:survey_app/navigations/route_navigation.dart';

class VoterInformationController extends GetxController with WidgetsBindingObserver{
   final TextEditingController voterInfoController = TextEditingController();
   Respondents voterDetail = Respondents();
   bool needToUpdateStatus = false;
   UpdateInformationResponse updateInformationResponse = UpdateInformationResponse();
   dynamic surveyId;
   ScrollController scrollController = ScrollController();
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);
  }
  @override
  void onInit() {
    var arguments = Get.arguments;
    if (arguments != null) {
      if (arguments["survey_id"] != null) {
        surveyId = arguments["survey_id"];
      }
      if (arguments["voter_detail"] != null) {
        voterDetail = arguments["voter_detail"];
      }
      if (arguments["update_info_flow"] != null) {
        needToUpdateStatus = arguments["update_info_flow"] ?? false;
      }
    }
    voterInfoController.text = voterDetail.description ?? "";
    update();
    super.onInit();
  }

  void updateInformation () {
    Map<String, dynamic> requestBody =  HashMap();
    requestBody.putIfAbsent("respondent_id", () => voterDetail.id);
    requestBody.putIfAbsent("description", () => voterInfoController.value.text);
    NetworkProvider().updateInformation(requestBody: requestBody,
        onSuccess: (data) {
      updateInformationResponse = data;
      if (updateInformationResponse.success == 1) {
        needToUpdateStatus = !needToUpdateStatus;
        update();

        final userListController = Get.find<UserListController>();
        userListController.loadVoters();
        Get.back();
      }
      },onError: (error) {

    });
  }
}