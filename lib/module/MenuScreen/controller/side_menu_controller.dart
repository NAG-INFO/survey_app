
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../apiservice/models/login_response.dart';
import '../../../navigations/route_navigation.dart';
import '../../../utils/alert_dialog.dart';
import '../../../utils/globals.dart';
import '../../../utils/preference_manager.dart';

class SideMenuController extends GetxController with WidgetsBindingObserver {

  @override
  void onInit() {
    //
    super.onInit();
  }
  @override
  void onClose() {
    //
    super.onClose();
  }
  callApi() {

  }
  logOutAlert (title, message, firstButtonText,secondText) {
    CustomAlert(Get.context!,
        titleText: TitleText(
            name: title,
            semantics: title,
            key: 'general_error_title_text'),
        contentText: ContentText(
            name:
            message.toString(),
            semantics: message.toString(),
            key: 'general_error_description_text'),
        okButton: OKButton(
            name:
            firstButtonText,
            action: () async {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              await prefs.remove("login_details");
              nativeUserId = null;
              nativeUserName = null;
              globalLoginresponse = loginResponseModel();
              currentPage = 0.obs;
              update();
              if (globalLoginresponse.user == null || globalLoginresponse.user?.id == null) {
                Get.offAllNamed(RouteName.LOGIN_ROUTE);
              }
            },
            semantics:
            firstButtonText,
            key: 'general_error_ok_button'),
        cancelButton: CancelButton(
            name: secondText,
            action: () async {
             Get.back();
            },
            semantics:
            secondText,
            key: 'general_error_cancel_button'),
        valKey: '');
  }
}