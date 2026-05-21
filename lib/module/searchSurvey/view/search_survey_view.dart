import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:survey_app/apiservice/network_provider.dart';

import '../../../navigations/route_navigation.dart';
import '../../../utils/globals.dart';
import '../controller/search_survey_controller.dart';

class SearchSurveyScreen extends GetView<SearchSurveyController> {
  const SearchSurveyScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SearchSurveyController>(builder: (controller) {
      return Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: Text(exitSurvey.tr),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.warning, color: Colors.orange, size: 28),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        exitSurveyReasonPrompt.tr,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: controller.reasons.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: DropdownButtonFormField<String>(
                        isExpanded: true,
                        decoration: const InputDecoration(
                          filled: true,
                          fillColor: Color(0xFFE0E0E0),
                          border: OutlineInputBorder(),
                        ),
                        hint: Text(
                          controller.reasons[index],
                          style: const TextStyle(
                            fontSize: 14,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        value: controller.selectedReasons[index],
                        onChanged: (value) {
                          controller.selectedReasons[index] = value;
                          controller.update();
                        },
                        items: [controller.reasons[index]].map((String reason) {
                          return DropdownMenuItem<String>(
                            value: reason,
                            child: Text(reason, overflow: TextOverflow.ellipsis),
                          );
                        }).toList(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: controller.explanationController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: pleaseSpecify.tr,
                    filled: true,
                    fillColor: Color(0xFFF5F5F5),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    controller.update();
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          if (controller.explanationController.text.isNotEmpty) {
                            await controller.callPause();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: controller.explanationController.text.isNotEmpty
                              ? Colors.red
                              : Colors.grey,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          exitSurvey.tr,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.back();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          continueSurvey.tr,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });
  }


}