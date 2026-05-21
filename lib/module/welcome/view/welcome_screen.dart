import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:survey_app/assets/asset_config.dart';
import 'package:survey_app/module/welcome/Controller/welcome_screen_controller.dart';
import 'package:survey_app/navigations/route_navigation.dart';
import 'package:survey_app/utils/globals.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder <WelcomeScreenController>(builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: SafeArea(
              child: Column(
                children: [
                  Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.all(20),
                    child: GestureDetector(
                      onTap: () {
                        },
                      child: Image.asset(
                        CLOSE_ICON,
                        color: Colors.black,
                        scale: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          welcomeScreenDescriptionText.tr,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 30),
                        Container(
                          height: Get.height * 0.43,
                          child: ListView.builder(
                              itemCount: controller.securityItems.length,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                final item = controller.securityItems[index];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 14.0),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.only(top: 2),
                                        child: Icon(
                                          Icons.check_box_sharp,
                                          color: Colors.green,
                                          size: 20,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          item,
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                        ),
                        const SizedBox(height: 30),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Obx(() => Checkbox(
                                value: controller.acceptTerms.value,
                                onChanged: controller.toggleTerms,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(top: 12),
                                child: Text(
                                  welcomeScreenCheckboxDescriptionText.tr,
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        // Login button
                        Obx(() => Center(
                          child: ElevatedButton(
                          onPressed: () {
                            Get.offAllNamed(RouteName.DASHBOARD_ROUTE);
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor:controller.acceptTerms.value ? Colors.blue : Colors.grey,
                              minimumSize: const Size(180, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            child: Text(
                              welcomeScreenLoginButtonText.tr,
                              style: const TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
                        ),),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    );
  }
}