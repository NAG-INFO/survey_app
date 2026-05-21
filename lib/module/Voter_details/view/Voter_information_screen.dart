import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:survey_app/assets/asset_config.dart';
import 'package:survey_app/navigations/route_navigation.dart';


import '../Controller/voter_information_controller.dart';

class VoterInformationScreen extends GetView<VoterInformationController> {
  const VoterInformationScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<VoterInformationController>(builder: (controller){
      return Scaffold(
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: SingleChildScrollView(
            controller: controller.scrollController,
            child: Column(
              children: [
                Container(
                  alignment: Alignment.centerRight,
                  margin: const EdgeInsets.only(right: 20, top: 20),
                  child: GestureDetector(
                    child:  Image.asset(
                      CLOSE_ICON,
                      color: Colors.black,
                      scale: 1.5,
                    ),onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
               controller.needToUpdateStatus ?UpdateVoterStatusTitle(context)
                    : SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFFFD3B6), // Light peach
                              Color(0xFFB2F7EF), // Light green
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Voter Information",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 20),
                             Image.asset(
                               controller.voterDetail.gender!.toLowerCase() ==
                                      "m".toLowerCase()
                                  ? MAN_ICON
                                  : WOMAN_ICON,
                              scale: 0.95,
                            ),
                        /*    const SizedBox(height: 8),
                            const Text(
                              "29",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),*/
                            const SizedBox(height: 24),
                            Text(
                              "EPIC: ${controller.voterDetail.epicNumber}",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            infoRow('Elector’s Name', controller.voterDetail.name ?? ""),
                            infoRow('Relation Name', controller.voterDetail.relationName ?? ""),
                            infoRow('District', controller.voterDetail.state ?? ""),
                            infoRow('Constituency', controller.voterDetail.assemblyConstituency ?? ""),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                      if(!controller.needToUpdateStatus) Container(
                        margin: EdgeInsets.only(top: 40),
                        child: Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  Get.toNamed(RouteName.START_SURVEY,arguments: {"survey_id" : controller.surveyId,"respondent_id" : controller.voterDetail.id});
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                    minimumSize: const Size(100, 80)
                                ),
                                child: const Text(
                                  ' Start\nSurvey',
                                  style: TextStyle(fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  controller.needToUpdateStatus = !controller.needToUpdateStatus;
                                  controller.update();
                                  },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey,
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                    minimumSize: const Size(100, 80)),
                                child: const Text(
                                  ' Update\nStatus',
                                  style: TextStyle(fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if(controller.needToUpdateStatus)  voterInfoTextFieldWidget(context,controller),
                if(controller.needToUpdateStatus)  UpdateInformationButton(context),

              ],
            ),
          ),
        ),
      );
    });
  }
  static Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2,horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: Text(
              "$title",
              style: const TextStyle(
                fontSize: 16,
              ),
              textAlign: TextAlign.start,
            ),
          ),Text(
            " : ",
            style: const TextStyle(
              fontSize: 16,
            ),
            textAlign: TextAlign.start,
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }

  Widget voterInfoTextFieldWidget(BuildContext context,VoterInformationController controller) {
    return Padding(
      padding: const EdgeInsets.only(left: 16,right: 16,top: 17),
      child: TextField(
        controller: controller.voterInfoController,
        maxLines: 4,
        decoration: InputDecoration(
          hintText: "Type the information",
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: BorderSide.none,

          ),
        ),
      ),
    );
  }
  Widget UpdateVoterStatusTitle(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.0,vertical: 10),
      child: Text(
        'Update Voter Status',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      alignment: Alignment.centerLeft,
    );
  }
  Widget UpdateInformationButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: ElevatedButton(
        onPressed: (){
          controller.updateInformation();
          controller.update();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: const Text(
          'Update Information',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
        ),
      ),
    );
  }
}