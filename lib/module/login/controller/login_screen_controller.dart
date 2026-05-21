import 'dart:async';
import 'dart:collection';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:location/location.dart';
import 'package:survey_app/apiservice/models/login_response.dart';
import 'package:survey_app/apiservice/network_provider.dart';
import 'package:survey_app/navigations/route_navigation.dart';
import 'package:survey_app/utils/common_utils.dart';
import 'package:survey_app/utils/globals.dart';
import 'package:survey_app/utils/preference_manager.dart';
import 'package:url_launcher/url_launcher.dart';

class LoginFlowController extends GetxController {
  final int otpLength = 6;
  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;
  Rx<TextEditingController> mobileNumberFieldController = TextEditingController().obs;
  loginResponseModel loginResponse = loginResponseModel();
  bool isScreenDataUpdated = false;
  String otpText = "";
  bool invalidOtp = false;
  TextEditingController otpController = TextEditingController();
  int start = 30; // Countdown in seconds
  Timer? timer;
  bool canResend = false;
  bool enableLogin = true;
  @override
  Future<void> onInit() async {
    super.onInit();
   // controllers = List.generate(otpLength, (_) => TextEditingController());
   // focusNodes = List.generate(otpLength, (_) => FocusNode());
  /*  if(await checkLocationAccess()){
      currentPage = 2.obs;
    } else {
      currentPage = 0.obs;
    }*/
    otpController = TextEditingController();
    isScreenDataUpdated = true;
    startTimer();
    update();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    timer?.cancel();
    super.onClose();

  }

  void startTimer() {
      start = 30;
      canResend = false;
      update();

    timer?.cancel(); // Cancel existing timer if any

    timer = Timer.periodic(Duration(seconds: 1), (Timer timer) {
      if (start == 0) {
        canResend = true;
        timer.cancel();
        update();
      } else {
          start--;
          update();
      }
    });
  }

  void resendOtp() {
    if (canResend) {
      // Add your resend OTP logic here
      print('Resend OTP');
      startTimer(); // Restart the timer
    }
  }

  @override
  void dispose() {
    controllers.forEach((c) => c.dispose());
    focusNodes.forEach((f) => f.dispose());
    super.dispose();
  }

  void updatePage(int page) {
      currentPage = page.obs;
      update();
  }


  validateOtp() {
    if(otpText.toString().trim() == loginResponse.otp!.toString().trim()){
      globalLoginresponse = loginResponse;
      nativeUserId = loginResponse.user!.id;
      nativeUserName = loginResponse.user!.name;
      SharedPreferenceUtils.setString("login_details",jsonEncode(loginResponse));
      Get.toNamed(RouteName.WELCOME_SCREEN_ROUTE);
    } else {
      invalidOtp= true;
      update();
    }
  }
  loginClickAction(String mobileNumber) {

      Map<String, dynamic> loginRequestbody() {
        Map<String, dynamic> queryMap = HashMap();
        queryMap.putIfAbsent("mobile", () => mobileNumber);
        return queryMap;
    }
    NetworkProvider().validateLoginDetails(
       requestbody : loginRequestbody(),
      onSuccess: (data) {
        loginResponse  = data;
        globalLoginresponse  = data;

        if(loginResponse.success == 1 && (loginResponse.token ?? "").isNotEmpty) {
          updatePage(3);
        } else {
          showGeneralErrorAlert("",loginResponse.msg,"ok");
        }
        update();
      },
      onError: (error) {
        print(error);
      });
  }

  callResendOtpApi(String mobileNumber) {
    Map<String, dynamic> loginRequestbody() {
      Map<String, dynamic> queryMap = HashMap();
      queryMap.putIfAbsent("mobile", () => mobileNumber);
      return queryMap;
    }
    NetworkProvider().validateLoginDetails(
        requestbody : loginRequestbody(),
        onSuccess: (data) {
          loginResponse  = data;
          globalLoginresponse  = data;

          if(loginResponse.success == 1 && (loginResponse.token ?? "").isNotEmpty) {
            enableLogin = true;
            update();
            startTimer();
          } else {
            enableLogin = true;
            update();
            showGeneralErrorAlert("",loginResponse.msg,"ok");
          }
          update();
        },
        onError: (error) {
          print(error);
        });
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

  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      throw 'Could not launch $launchUri';
    }
  }

}
