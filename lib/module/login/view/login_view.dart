
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:survey_app/assets/asset_config.dart';
import 'package:survey_app/module/login/controller/login_screen_controller.dart';
import 'package:survey_app/navigations/route_navigation.dart';
import 'package:survey_app/utils/common_utils.dart';
import 'package:survey_app/utils/globals.dart';
import 'package:survey_app/utils/preference_manager.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:url_launcher/url_launcher.dart';



class LoginFlowView extends GetView<LoginFlowController> {
   LoginFlowView({super.key});



  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginFlowController>(builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          resizeToAvoidBottomInset: false,
          body: controller.isScreenDataUpdated ? SafeArea(
            child: Obx(() {
              switch (currentPage.value) {
                case 0:
                  return loginScreen1(controller);
                case 1:
                  return loginScreen2(controller);
                case 2:
                  return loginScreen3(controller);
                case 3:
                  return otpScreen(controller);
                default:
                  return loginScreen1(controller);
              }
            }),
          ) :  Center(child: CircularProgressIndicator())
        );
      }
    );
  }

  Widget loginScreen1(LoginFlowController controller) {
    return SizedBox(
      height: Get.height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            height: 160,
          ),
          Image.asset(
            LOGIN_TICK_ICON,
            scale: 1.8,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 25.0,bottom: 15.0),
            child: Text(
              loginScreenLocationAccessText.tr,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black,
                fontWeight: FontWeight.bold
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildButton(Platform.isAndroid ? yesButton.tr : continueText.tr, Colors.blueAccent, () async {
               // if(await controller.checkLocationAccess()){
                     controller.updatePage(2);
                /*} else {
                  showLocationAlert("","Please enable location services and grant location permission to continue.","ok");
                }*/
              }),
             Platform.isAndroid ? const SizedBox(width: 16) : const SizedBox(),
              Platform.isAndroid ?  _buildButton(noButton.tr, Colors.grey, () {
                controller.updatePage(1);
              }) : Container(),
            ],
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 50),
            child: GestureDetector(
              onTap: () {
                // Handle support click
                makePhoneCall(contactNumber);
              },
              child: Text.rich(
                TextSpan(
                  text: loginScreenTechnicalSupportText.tr,
                  style: const TextStyle(color: Colors.grey, fontSize: 16),
                  children: [
                    TextSpan(
                      text: loginScreenClickHereText.tr,
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                          fontSize: 16
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget loginScreen2(LoginFlowController controller) {
    return SizedBox(
      height: Get.height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.all(5),
            child: IconButton(
              icon: const Icon(Icons.close,color: Colors.black, size: 30),
              onPressed: () {
                controller.updatePage(0);
              },
            ),
          ),
          const SizedBox(height: 180),
          Text(
            loginScreen2EnglishDescriptionText.tr,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 20),
          Text(
            loginScreen2TamilDescriptionText.tr,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 30),
          SizedBox(
            width: 220,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              child: Text(
                loginScreen2ContactSupportText.tr,
                style: const TextStyle(fontSize: 16,
                color: Colors.white),
              ),
            ),
          ),

          const Spacer(),
          Column(
            children: [
              Image.asset(
                LOGIN_TICK_ICON,
                scale: 2.3,
              ),
              const SizedBox(height: 50),
            ],
          ),
        ],
      ),
    );
  }

  Widget loginScreen3(LoginFlowController controller) {
    return SingleChildScrollView(
      //reverse: true,
      padding: EdgeInsets.only(bottom: 30.0),
      child: Container(
        height: Get.height,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              height: 160,
            ),
            Image.asset(
              LOGIN_TICK_ICON,
              scale: 2,
            ),
            Container(
              margin: const EdgeInsets.only(left: 32,right: 32, top: 35,bottom: 10),
              child: TextField(
                controller: controller.mobileNumberFieldController.value,
                textAlign: TextAlign.center,
                onChanged: (value){
                  controller.update();
                },
                decoration: InputDecoration(
                  hintText: 'Registered Mobile Number',
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 16,),
                  contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                ),
                keyboardType: TextInputType.phone,
                maxLength: 10,
              ),
            ),
            SizedBox(
              width: 150,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if ((controller.mobileNumberFieldController.value.text ?? "").isNotEmpty) {
                    if (controller.mobileNumberFieldController.value.text.length == 10 ) {
                      controller.loginClickAction(
                          controller.mobileNumberFieldController.value.text ??
                              "");
                    } else {
                        showGeneralErrorAlert("Oops", "Your mobile number must be 10 digits.", "Ok");
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: (controller.mobileNumberFieldController.value.text ?? "").isNotEmpty  ? Colors.blueAccent :Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text(
                  "Login Now",
                  style: TextStyle(fontSize: 18,
                      color: Colors.white,
                  fontWeight: FontWeight.bold),
                ),
              ),
            ),
      
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 50),
              child: GestureDetector(
                onTap: () {
                  // Handle support click
                  makePhoneCall(contactNumber);
                },
                child: Text.rich(
                  TextSpan(
                    text: loginScreenTechnicalSupportText.tr,
                    style: const TextStyle(color: Colors.grey, fontSize: 16),
                    children: [
                      TextSpan(
                        text: loginScreenClickHereText.tr,
                        style: const TextStyle(
                          decoration: TextDecoration.underline,
                          fontSize: 16
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget otpScreen(LoginFlowController controller) {
    return SingleChildScrollView(
     //reverse: true,
      child: Container(
        height: Get.height,
        child: Builder(
          builder: (context) {
            WidgetsBinding.instance.addPostFrameCallback((_){
              controller.otpController = TextEditingController();
            });
            return WillPopScope(
              onWillPop: () {
                controller.updatePage(2);
                return Future.value(true);
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.all(5),
                    child: IconButton(
                      icon: const Icon(Icons.close,color: Colors.black, size: 30),
                      onPressed: () {
                        controller.updatePage(2);
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 170,
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(0.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            otpScreenDescriptionText.tr,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 32),
                         /* OtpTextField(
                            numberOfFields: 6,
                            borderColor: Color(0xFF512DA8),
                            //set to true to show as box or false to show as dash
                            showFieldAsBox: true,
                            keyboardType: TextInputType.number,
                            //runs when a code is typed in
                            onCodeChanged: (String code) {
                              //controller.otpText = code;
                              //handle validation or checks here
                            },
                            //runs when every textfield is filled
                            onSubmit: (String verificationCode){
                              controller.otpText = verificationCode;
                              *//*showDialog(
                                  context: context,
                                  builder: (context){
                                    return AlertDialog(
                                      title: Text("Verification Code"),
                                      content: Text('Code entered is $verificationCode'),
                                    );
                                  }
                              );*//*
                            }, // end onSubmit
                          ),*/
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10.0),
                            child: Container(
                              width: Get.width * 0.75,
                              child: PinCodeTextField(
                                appContext: Get.context!,
                                controller: controller.otpController,
                                length: 6,
                                keyboardType: TextInputType.number,
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                obscureText: false,
                                animationType: AnimationType.fade,
                                pinTheme: PinTheme(
                                  shape: PinCodeFieldShape.box,  // 👈 This makes it a box
                                  borderRadius: BorderRadius.circular(5),
                                  fieldHeight: 50,
                                  fieldWidth: 40,
                                  activeFillColor: Colors.white,
                                  selectedFillColor: Colors.white,
                                  inactiveFillColor: Colors.white,
                                  activeColor: Colors.blue,
                                  selectedColor: Colors.green,
                                  inactiveColor: Colors.grey,
                                ),
                                animationDuration: Duration(milliseconds: 300),
                                enableActiveFill: true, // 👈 Important for box fill style
                                onCompleted: (value) {
                                  print("Completed: $value");
                                  controller.otpText = value;
                                },
                                onChanged: (value) {
                                  print(value);
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          controller.invalidOtp ?
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 20.0),
                                  child: Text("Invalid OTP", style: TextStyle(color: Colors.red),),
                                ),
                              ) : Container(),
                          SizedBox(
                            width: 150,
                            child: ElevatedButton(
                              onPressed: () {
                                if (controller.otpText.length == 6 && controller.enableLogin) {
                                  controller.validateOtp();
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: controller.enableLogin ? Colors.blue : Colors.grey,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                )
                              ),
                              child: Text(
                                otpScreenEnterOtpText.tr,
                                style: const TextStyle(fontSize: 17,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          controller.canResend ? GestureDetector(
                            child: Text(
                              otpScreenResendOtpText.tr,
                              style: const TextStyle(color: Colors.grey, fontSize: 16,
                              fontWeight: FontWeight.bold),
                            ),
                            onTap: () {
                              controller.enableLogin = false;
                              controller.update();
                              controller.callResendOtpApi(controller.mobileNumberFieldController.value.text);
                            },
                          ) : Text(
                            "Resend OTP in ${controller.start} seconds",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: Get.height * 0.05,
                  ),
                  Expanded(
                    child: Container(
                      width: Get.width,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            child: Image.asset(
                              LOGIN_TICK_ICON,
                              scale: 2.3,
                            ),
                          ),
                           SizedBox(height: Get.height * 0.05),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
        ),
      ),
    );
  }

  Widget _buildButton(String text, Color color, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0.0),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16,
        color: Colors.white,
        fontWeight: FontWeight.bold),
      ),
    );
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

