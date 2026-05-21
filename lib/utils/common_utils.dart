import 'dart:async';
import 'dart:convert';
import 'package:get/get.dart';
import 'package:location/location.dart' as loc;
import 'package:survey_app/utils/alert_dialog.dart';

import '../navigations/route_navigation.dart';
import 'globals.dart';



List<T> removeDuplicates<T>(List<T> inputList) {
  Set<T> uniqueSet = Set<T>.from(inputList);
  List<T> uniqueList = List<T>.from(uniqueSet);
  return uniqueList;
}

class LocationUtils {
  loc.Location location = loc.Location();

  Future<bool> isLocationPermissionsGranted() async {
    bool locationStatus=false;
    loc.PermissionStatus permission = await location.hasPermission();
    if (permission == loc.PermissionStatus.denied) {
      locationStatus = false;
    } else if (permission != loc.PermissionStatus.granted) {
      locationStatus = true;
    } else if (permission != loc.PermissionStatus.grantedLimited) {
      locationStatus = true;
    }
    return locationStatus;
  }

  Future<bool> isLocationServicesEnabled() async {
    return await location.serviceEnabled();
  }

}

void getPrettyJSONString(jsonObject) {
  var encoder = const JsonEncoder.withIndent("     ");
  Get.log("Response: ${encoder.convert(jsonObject)}");
}

String splitforADA(String input) {
  return input.split("").toString();
}

String stringReplace(
    {required String value, required String findString, required String replaceString}) {
  return value.replaceAll(findString, replaceString);
}

String doubleToString({dynamic value, int fractionDigits = 2}) {
  double doubleValue= value as double;
  return doubleValue.toStringAsFixed(fractionDigits);
}


showGeneralErrorAlert (title, error, firstButtonText) {
  CustomAlert(Get.context!,
      titleText: TitleText(
          name: title,
          semantics: title,
          key: 'general_error_title_text'),
      contentText: ContentText(
          name:
          error,
          semantics: error,
          key: 'general_error_description_text'),
      okButton: OKButton(
          name:
          firstButtonText,
          action: () async {
            Get.back();
          },
          semantics:
          firstButtonText,
          key: 'general_error_ok_button'),
      valKey: '');
}
showLocationAlert (title, error, firstButtonText) {
  CustomAlert(Get.context!,
      titleText: TitleText(
          name: title,
          semantics: title,
          key: 'general_error_title_text'),
      contentText: ContentText(
          name:
          error,
          semantics: error,
          key: 'general_error_description_text'),
      okButton: OKButton(
          name:
          firstButtonText,
          action: () async {
            if ((globalLoginresponse.token ?? "").isNotEmpty) {
               Get.offAllNamed(RouteName.DASHBOARD_ROUTE);
            } else {
              currentPage = 2.obs;
              Get.offAllNamed(RouteName.LOGIN_ROUTE);
            }
          },
          semantics:
          firstButtonText,
          key: 'general_error_ok_button'),
      valKey: '');
}
