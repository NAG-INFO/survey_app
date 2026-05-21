import 'dart:io';

import 'package:app_settings/app_settings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:location/location.dart';

import '../../../apiservice/network_provider.dart';
import '../../../navigations/route_navigation.dart';
import '../../../utils/globals.dart';
import '../../StartSurvey/controller/start_survey_controller.dart';
import '../Controller/location_off_controller.dart';
import 'package:survey_app/utils/globals.dart';

class LocationOffScreen extends GetView<LocationOffController> {
  LocationOffScreen({super.key});

  LocationOffController controller = Get.put(LocationOffController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LocationOffController>(builder: (controller) {
      return WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
          appBar: controller.isFromManualVoterLocal ?  AppBar(
            automaticallyImplyLeading: false,
            title: const Text("Add Voter Information",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),maxLines: 36,),
          ) : null,
          body: controller.isLocationEnable ? controller.isFromManualVoterLocal ? AddVoter() : SuccessMessageWidget(
            title: surveyCompletedEn.tr,
            subtitle: surveyCompletedTa.tr,
            buttonText: backToDashboard.tr,
            onButtonPressed: () {
              Get.offAllNamed(RouteName.DASHBOARD_ROUTE);
            },
          )
              :Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                // App logo and title
                 Column(
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      color: Colors.blue,
                      size: 80,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      rightPolls.tr,
                      style: const TextStyle(
                        color: Colors.blue,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Warning text
                 Column(
                  children: [
                    Text(
                      locationOffEn.tr,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      locationOffTa.tr,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                // Buttons
                SizedBox(
                  width: double.infinity,
                  child: GestureDetector(
                    onTap: ()  {
                      AppSettings.openAppSettings(type: AppSettingsType.location);
                      },
                    child: Container(
                        alignment: Alignment.center,
                        height: 50,
                        width: 50,
                        color: Colors.blue,
                        child:  Text(enableLocation.tr,
                          style: const TextStyle(color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        )),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: GestureDetector(
                    onTap: () {
                      // Contact support action
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 50,
                      width: 50,
                      color: Colors.blue,
                        child:  Text(contactSupport.tr,
                          style: const TextStyle(color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                        )),
                  ),
                ),
                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget AddVoter() {
    return controller.isApiLoaded ?  SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            /*Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 10),
              child: TextFormField(
                controller: controller.epicController,
                decoration: InputDecoration(
                  hintText: epicNo.tr,
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  controller.update();
                },
              ),
            ),*/
            /*SizedBox(
              height: 10,
            ),
            Text("or"),
            SizedBox(
              height: 10,
            ),*/
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 10),
              child: TextFormField(
                controller: controller.nameController,
                //maxLines: 4,
                decoration: InputDecoration(
                  hintText: name.tr,
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  controller.update();
                },
              ),
            ),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 10),
                child: DropdownButtonFormField<String>(
                  value: controller.selectedConstituencyId,
                  hint: const Text("Select Constituency*"),
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                  items: controller.constituencyResponse.entries.map<DropdownMenuItem<String>>((entry) {
                    return DropdownMenuItem<String>(
                      key: Key("constituency"),
                      value: entry.key, // '1', '2', '3'
                      child: Text(entry.value), // "Kuniyamuthur", etc.
                    );
                  }).toList(),
                  onChanged: (value) {
                    controller.selectedConstituencyId = null;
                    controller.selectedConstituencyId = value;
                    controller.selectedDivisionId = null;
                    controller.constituencyDivisionResponse = null;
                    controller.update();
                    controller.getConstituencyDivisionData(controller.selectedConstituencyId);
                    print("Selected Division ID: $value");
                    print("Selected Division Name: ${controller.constituencyResponse[value]}");
                  },
                )
            ),
            controller.selectedConstituencyId != null && controller.constituencyDivisionResponse != null ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 10),
              child: DropdownButtonFormField<String>(
                value: controller.selectedDivisionId ?? null,
                hint: const Text("Select Division*"),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                ),
                items: controller.constituencyDivisionResponse.entries.map<DropdownMenuItem<String>>((entry) {
                  return DropdownMenuItem<String>(
                    key: Key("division"),
                    value: entry.key, // '1', '2', '3'
                    child: Text(entry.value), // "Kuniyamuthur", etc.
                  );
                }).toList(),
                onChanged: (value) {
                   controller.selectedDivisionId = value;
                   controller.update();
                  print("Selected Division ID: $value");
                  print("Selected Division Name: ${controller.constituencyDivisionResponse[value]}");
                },
              )
            ) : Container(),
            SizedBox(
              height: 20,
            ),
            Container(
              width: double.infinity,
              height: 40,
              margin: const EdgeInsets.symmetric(vertical: 5,horizontal: 0),
              child: ElevatedButton(
                onPressed: () async {
                  if (/*controller.epicController.text.isNotEmpty || */(controller.selectedConstituencyId != null && controller.selectedDivisionId != null && controller.selectedDivisionId!.isNotEmpty)) {
                    Map<String, dynamic> requestBody = {
                      "id": tempRespondentId,
                      /*"epic_number": controller.epicController.text,*/
                      "name": controller.nameController.text,
                      "constituency": controller.selectedConstituencyId,
                      "constituency_division": controller.selectedDivisionId
                    };
                    await NetworkProvider().createRespondent(
                        requestBody: requestBody,
                        onSuccess: (data) {
                          tempRespondentId = null;
                          isFromManualVoter = false;
                          controller.isFromManualVoterLocal = false;
                          controller.update();
                        },
                        onError: (error) {

                        }
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: controller.epicController.text.isNotEmpty || (controller.selectedConstituencyId != null && controller.selectedDivisionId != null && controller.selectedDivisionId!.isNotEmpty) ? Colors.blue : Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: const Text(
                  'Update Information',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ) : Center(
      child: CircularProgressIndicator(),
    );
  }
}
class SuccessMessageWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onButtonPressed;

  const SuccessMessageWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.check_box,
                  color: Colors.green,
                ),
                const SizedBox(width: 8),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 32),

        SizedBox(
          width: Get.width - 150,
          child: GestureDetector(
            onTap: onButtonPressed,
            child: Container(
                alignment: Alignment.center,
                height: 50,
                width: 50,
                color: Colors.blue,
                child:  Text(
                  buttonText,
                  style: const TextStyle(color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                )),
          ),
        ),

        const Spacer(),
         Column(
          children: [
            const Icon(
              Icons.check_circle_outline,
              color: Colors.blue,
              size: 60,
            ),
            const SizedBox(height: 8),
            Text(
              rightPolls.tr,
              style: const TextStyle(
                color: Colors.blue,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}