
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:survey_app/apiservice/models/user_list_response.dart';
import 'package:survey_app/apiservice/network_provider.dart';
import 'package:survey_app/utils/common_utils.dart';
import 'package:survey_app/utils/globals.dart';

class Voter {
  final String name;
  final String relation;
  final String epicNumber;
  final String district;
  final String constituency;
  final int age;
  final Gender gender;
  final bool hasMessage;

  Voter({
    required this.name,
    required this.relation,
    required this.epicNumber,
    required this.district,
    required this.constituency,
    required this.age,
    required this.gender,
    this.hasMessage = false,
  });
}

enum Gender { male, female }

// CONTROLLERS
class UserListController extends GetxController {
   List voters = <Respondents>[];
   final filteredVoters = <Respondents>[].obs;
   String? searchString;
   bool isApiLoaded = false;
   String? zones;
   String? constituency;
   String? selectedConstituencyZone;
   dynamic surveyId;
   int filterCount = 0;
  @override
  void onInit() {
    super.onInit();
    isFromManualVoter = false;
    var arguments = Get.arguments;
    if (arguments != null) {
      if (arguments["survey_id"] != null) {
        surveyId = arguments["survey_id"];
      }
      if(arguments["zones"] != null && arguments["zones"].toString().isNotEmpty) {
        zones = arguments["zones"].toString();
      }
      if(arguments["constituency"] != null && arguments["constituency"].toString().isNotEmpty) {
        constituency = arguments["constituency"].toString();
      }
      if(arguments["selected_constituency_zone"] != null && arguments["selected_constituency_zone"].toString().isNotEmpty) {
        selectedConstituencyZone = arguments["selected_constituency_zone"].toString();
      }
      if(arguments["search_string"] != null && arguments["search_string"].toString().isNotEmpty) {
        searchString = arguments["search_string"].toString();
      }
    }
    loadVoters(
      searchString: searchString,
      zones: zones,
      constituencies: constituency,
      divisions: selectedConstituencyZone,
      surveyId : surveyId
    );
   // ever(searchQuery, (_) => filterVoters());
  }

  loadVoters({String? searchString, String? zones,String? constituencies,String? divisions, dynamic surveyId}) async {
    Map<String, dynamic> requestBody =  HashMap();
    requestBody.putIfAbsent("limit", () => 10);
    requestBody.putIfAbsent("page", () => 0);
    filterCount = 0;
    if ((searchString ?? "").isNotEmpty) {
      filterCount++;
      requestBody.putIfAbsent("search",() => searchString.toString());
    }
    if ((zones ?? "").isNotEmpty) {
      filterCount++;
      requestBody.putIfAbsent("zones", () => zones);
    }
    if ((constituencies ?? "").isNotEmpty) {
      filterCount++;
      requestBody.putIfAbsent("constituencies", () => constituencies);
    }
    if ((divisions ?? "").isNotEmpty) {
      filterCount++;
      requestBody.putIfAbsent("divisions", () => divisions);
    }
    if ((surveyId.toString() ?? "").isNotEmpty) {
      requestBody.putIfAbsent("survey_id", () => int.parse(surveyId.toString()));
    }
    voters = [];
    NetworkProvider().getUserList(
        requestBody: requestBody,onSuccess:(data) {
       UserListResponse response = data;
       if (response.success == 1) {
         voters = response.respondents ?? [];
          update();
       } else {
         showGeneralErrorAlert("OOPS", response.msg, "Ok");
       }
       isApiLoaded = true;
       update();

    } ,onError:(error) {
      isApiLoaded = true;
      update();
    } );
    
  }
  

  Color? getCardColor(Respondents voter) {
    if ((voter.gender ?? "").toLowerCase() == "m".toLowerCase()) {
      return Colors.lightBlue.withOpacity(0.1);
    } else if ((voter.gender ?? "").toLowerCase() == "f".toLowerCase()) {
      return Colors.pink.withOpacity(0.1);
    }
    return Colors.lightBlue.withOpacity(0.1);
  }
}