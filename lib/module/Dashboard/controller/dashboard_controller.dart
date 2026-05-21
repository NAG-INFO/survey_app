import 'dart:collection';
import 'dart:io';
import 'dart:math';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sprintf/sprintf.dart';
import 'package:survey_app/apiservice/models/dashboard_api_response.dart';
import 'package:survey_app/apiservice/network_provider.dart';
import 'package:survey_app/module/Dashboard/view/dashboard_screen.dart';
import 'package:survey_app/utils/globals.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:version/version.dart';

import '../../../utils/app_update/src/upgrader.dart';

class DashboardController extends GetxController {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  String userName = globalLoginresponse.user?.name  ?? "";
  GetDashboardDetails dashboardDetailsResponse = GetDashboardDetails();
  List<String> constituencies = [
   /* "Coimbatore South",
    "Coimbatore North",
    "Kavundampalayam"*/
  ];

  final List<Color> constituencyColors = [
    const Color(0xFFFFFCD1), // Light yellow
    const Color(0xFFE5F9E0), // Light green
    const Color(0xFFE6E9F9), // Light blue
  ];
  List<String> dateKeys =[];
  List<int> surveyValues = [];
  final List<SurveyData> dailyReportData = [
    SurveyData("Mar 1", 119),
    SurveyData("Mar 2", 119),
    SurveyData("Mar 3", 79),
    SurveyData("Mar 4", 37),
    SurveyData("Mar 5", 92),
    SurveyData("Mar 6", 90),
    SurveyData("Mar 7", 79),
    SurveyData("Mar 8", 25),
    SurveyData("Mar 9", 119),
  ];
  int? surveryor_id;
  @override
  void onInit() async {
    await isAppUpdateAlert();
    surveyResponseId = null;
    tempRespondentId = null;
    isFromManualVoter = false;
    if (Get.arguments != null) {
      if (Get.arguments["surveyor_id"] != null) {
        surveryor_id = Get.arguments["surveyor_id"];
        userName = Get.arguments["name"];
      }
    }
    getDashboardDetails();
    super.onInit();
  }

  Color getRandomLightColor() {
    final Random random = Random();
    // Generate high values (200–255) for R, G, B to keep it light
    int r = 200 + random.nextInt(56); // 200–255
    int g = 200 + random.nextInt(56);
    int b = 200 + random.nextInt(56);
    return Color.fromARGB(255, r, g, b);
  }

  void getDashboardDetails () {
    Map<String, dynamic> queryParams() {
      Map<String, dynamic> queryMap = HashMap();
      if (surveryor_id != null) {
        queryMap.putIfAbsent(
            "surveyor_id", () => int.parse(surveryor_id.toString()));
      }
      return queryMap;
    }
    NetworkProvider().getDashboardDetails(
        queryParams: queryParams(),
        onSuccess: (data) {
          dashboardDetailsResponse = data;
          constituencies.clear();
          final assignedConstituencies = dashboardDetailsResponse.data?.assignedConstituencies;
          constituencies  = assignedConstituencies!.values.map((e) => e.toString()).toList();

          if (dashboardDetailsResponse.data?.dateWiseSurveys != null) {
            dateKeys = dashboardDetailsResponse.data?.dateWiseSurveys?.keys.toList() ?? [];     // List of all keys (e.g., dates)
            surveyValues = dashboardDetailsResponse.data?.dateWiseSurveys?.values.toList() ?? []; // Corresponding values

            print('Keys: $dateKeys');
            print('Values: $surveyValues');
          }

          update();
        },onError: (error) {
          print(error);
        });
  }

  Future isAppUpdateAlert([bool? isDashboard]) async {
    await showAppUpdateAlert();
  }

  Future isNewVersionAvailable () async {
    await Upgrader().initialize();
    // if(Get.currentRoute != RouteName.LANDING_ROUTE) {
    // commonController.dismissGeneralLoader();
    // }
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    if(appStoreVersion.isNotEmpty) {
      final playStoreVersion = Version.parse(appStoreVersion);
      final installedVersion = Version.parse(packageInfo.version);
      bool available = playStoreVersion > installedVersion;
      return available;
    }
    return false;
  }

  showAppUpdateAlert() async {
    var isVersionNeedUpdate = await isNewVersionAvailable();
    if (isVersionNeedUpdate) {
      showUpdatePopUp();
    }
  }

  showUpdatePopUp() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    return Platform.isAndroid ?
    showDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (context) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showPopup = true;
          });
          return WillPopScope(
            onWillPop: () async => false,
            child: AlertDialog(
              title: new Text(appUpdateTitleText.tr),
              content: Text(
                  sprintf(appUpdateVersionDetailsText.tr, [packageInfo.appName, appStoreVersion]),
                  style: TextStyle(
                      fontWeight: FontWeight.w400
                  )
              ),
              actions: <Widget>[
                isAppUpdateCancelButtonEnabled ? TextButton(
                  child: Text(appUpdateCancelText.tr),
                  onPressed: () {
                    showPopup = false;
                    Get.back();
                  },
                ) : Container(),
                TextButton(
                  child: Text(appUpdateNowText.tr),
                  onPressed: () async {
                    showPopup = false;
                    Get.back();
                    if (await canLaunchUrl(Uri.parse(appStoreURL))) {
                      try {
                        await launchUrl(Uri.parse(appStoreURL),
                            mode: Platform.isAndroid
                                ? LaunchMode.externalNonBrowserApplication
                                : LaunchMode.externalNonBrowserApplication);
                      } catch (e) {
                        print('launch to app store failed: $e');
                      }
                    } else {}
                  },
                ),
              ],
            ),
          );
        }
    ) :
    showCupertinoDialog(
        context: Get.context!,
        barrierDismissible: false,
        builder: (context) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showPopup = true;
          });
          return CupertinoAlertDialog(
            title: new Text(appUpdateTitleText.tr),
            content: Text(
                sprintf(appUpdateVersionDetailsText.tr, [packageInfo.appName, appStoreVersion]),
                style: TextStyle(
                    fontWeight: FontWeight.w400
                )
            ),
            actions: <Widget>[
              isAppUpdateCancelButtonEnabled ? CupertinoDialogAction(
                child: Text(appUpdateCancelText.tr),
                onPressed: () {
                  showPopup = false;
                  Get.back();
                },
              ) : Container(),
              CupertinoDialogAction(
                child: Text(appUpdateNowText.tr),
                onPressed: () async {
                  showPopup = false;
                  Get.back();
                  if (await canLaunchUrl(Uri.parse(appStoreURL))) {
                    try {
                      await launchUrl(Uri.parse(appStoreURL),
                          mode: Platform.isAndroid
                              ? LaunchMode.externalNonBrowserApplication
                              : LaunchMode.externalNonBrowserApplication);
                    } catch (e) {
                      print('launch to app store failed: $e');
                    }
                  } else {}
                },
              ),
            ],
          );
        }
    );
  }
}
class SurveyData {
  final String date;
  final int count;

  SurveyData(this.date, this.count);
}


