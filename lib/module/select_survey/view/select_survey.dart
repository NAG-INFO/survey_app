import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:survey_app/apiservice/models/select_survey_response.dart';
import 'package:survey_app/assets/asset_config.dart';
import 'package:survey_app/module/select_survey/controller/select_survey_controller.dart';
import 'package:survey_app/navigations/route_navigation.dart';
import 'package:survey_app/utils/globals.dart' as globals;
class surveySelectionview extends StatelessWidget {
  const surveySelectionview({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder <SurveySelectionController>(builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: !controller.isApiLoaded ?
          const Center(child: CircularProgressIndicator())
              : Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
              top: 30,
              left: 24,
              right: 24,
              bottom: 24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(top: 50),
                  child: GestureDetector(
                    child:  Image.asset(
                      CLOSE_ICON,
                      color: Colors.black,
                      scale: 1.5,
                    ),
                    onTap: () {
                        Get.back();
                    },
                  ),
                ),
                const Text(
                  'Select the Survey',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 20),
                ...controller.selectSurveyResponseData.surveys!.map((survey) => _buildSurveyOption(
                  survey: survey,
                )),
                const SizedBox(height: 40),
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildSurveyOption({
    required Surveys survey,
  }) {
    return GestureDetector(
      onTap: (){
        globals.searchString = "";
        //globals.selectedStateObject = controller.selectedStateObject;
        globals.selectedZoneObject = null;
        globals.selectedConstituencyObject = null;
        globals.selectedDivisionObject = null;
        Get.toNamed(RouteName.USER_LIST_ROUTE,arguments: {"survey_id" : survey.id});
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 13),
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: const Color(0xFFE6F0FA),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          survey.title ?? "",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}


