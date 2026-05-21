import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:survey_app/assets/asset_config.dart';
import 'package:survey_app/navigations/route_navigation.dart';
import 'package:survey_app/utils/common_utils.dart';

import 'package:survey_app/utils/globals.dart';
import '../controller/start_survey_controller.dart';

class StartSurveyScreen extends GetView<StartSurveyController> {
  const StartSurveyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StartSurveyController>(builder: (controller){
      return Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: Get.width,
                margin: const EdgeInsets.only(top: 30),
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  child:Image.asset(
                    CLOSE_ICON,
                    color: Colors.black,
                    scale: 1.5,
                  ),
                  onTap: () {
                    Get.back();
                  },
                ),
              ),
               Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '📋',
                    style: TextStyle(fontSize: 24),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      startSurveyScreen.tr,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  itemCount: controller.checklistItems.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 2),
                            child: const Icon(
                              Icons.check_box_sharp,
                              color: Colors.green,
                              size: 25,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              controller.checklistItems[index],
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(
                    value: controller.isAgreed,
                    onChanged: (value) {

                      controller.isAgreed = value ?? false;
                      controller.update();
                    },
                  ),
                   Expanded(
                    child: Text(
                      startSurveyScreenAcceptTerms.tr,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: controller.isAgreed
                      ? () async {
                    if(!await checkLocationAccess()) {
                      controller.startSurveyApiCall();
                    }else{
                      controller.startSurveyApiCall();
                    }
                  }: null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: Text(
                    startSurveyLabel.tr,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}