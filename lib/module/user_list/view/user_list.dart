import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:survey_app/apiservice/models/user_list_response.dart';
import 'package:survey_app/apiservice/network_provider.dart';
import 'package:survey_app/assets/asset_config.dart';
import 'package:survey_app/module/Voter_details/Controller/voter_information_controller.dart';
import 'package:survey_app/module/user_list/controller/user_list_controller.dart';
import 'package:survey_app/navigations/route_navigation.dart';
import 'package:survey_app/utils/globals.dart';

class UserListScreen extends GetView<UserListController> {
  const UserListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return GetBuilder<UserListController>(builder: (controller){
      return WillPopScope(
        onWillPop: () async {
          /*Get.offNamedUntil(
              RouteName.SURVEY_SELECT_ROUTE, (route) => false);*/
          return true;
        },
        child: Scaffold(
          backgroundColor: Colors.white,
        body: !controller.isApiLoaded ?
        const Center(child: CircularProgressIndicator())
            : SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: Get.width *0.85,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(
                             // flex: 1,
                              child: AddVoterButton(
                                iconData: Icons.search,
                              extra: controller.filterCount.toString(),
                              buttonName : "Search Voters",
                                  onTap: () {
                                    Get.toNamed(RouteName.SEARCH_VIEW,arguments: {"survey_id" : controller.surveyId});
                                  },
                              ),
                            ),
                            SizedBox(width: 5,),
                            Expanded(
                             // flex: 2,
                              child: AddVoterButton(
                                iconData: Icons.add_circle_outline_outlined,
                                  buttonName : "Add Voter Manually",
                                  onTap: () async {
                                    Map<String,String> requestBody = {};
                                    await NetworkProvider().createRespondent(
                                        requestBody: requestBody,
                                      onSuccess: (data) {
                                        isFromManualVoter = true;
                                        tempRespondentId = data.respondentId;
                                        Get.toNamed(RouteName.START_SURVEY,arguments: {"survey_id" : controller.surveyId,"respondent_id" : data.respondentId});
                                      },
                                      onError: (error) {

                                      }
                                    );
                                  },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width: Get.width * 0.048,
                      margin: const EdgeInsets.only(top: 10),
                      child: GestureDetector(
                        onTap: ()  {
                         /* Get.offNamedUntil(
                              RouteName.SURVEY_SELECT_ROUTE, (route) => false);*/
                          Get.back();
                        },
                        child:  Image.asset(
                          CLOSE_ICON,
                          color: Colors.black,
                          scale: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                controller.voters.length > 0 ? Expanded(
                  child: ListView.separated(
                    itemCount: controller.voters.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final voter = controller.voters[index];
                      return VoterCard(voter: voter,controller : controller);
                    },
                  )) : Container(
                    height: Get.height * 0.8,
                      child: Center(child: Text("No Respondents are available"))),
              ],
            ),
          ),
        ),
            ),
      );
    });
  }
}


class AddVoterButton extends StatelessWidget {
  final VoidCallback onTap;

  final dynamic buttonName;
  final IconData? iconData;
  final String? extra;

  const AddVoterButton({Key? key,required this.buttonName, this.iconData, this.extra, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            height: 35,
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Row(
              children: [
                Icon(iconData, color: Colors.black54,size: 20,),
                SizedBox(width: 3),
                Expanded(
                  //width: 100,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Text(
                          buttonName,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        extra != null && extra.toString() != "0" ? Positioned(
          right: -5,
          top: -5,
          child: CircleAvatar(
            radius: 8,
            backgroundColor: Colors.red,
            child:  Center(
              child: Text(
                extra.toString(),
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ) ,
        ) : Wrap()

      ],
    );
  }
}

class VoterCard extends GetView<UserListController> {

  const VoterCard({super.key, required this.voter, required this.controller});
  final Respondents voter;
  final UserListController controller;
  @override
  Widget build(BuildContext context) {
    final Color cardColor = controller.getCardColor(voter)!;
    return GestureDetector(
      onTap: () {
        Get.toNamed(RouteName.VOTER_INFO_SCREEN,arguments: {"voter_detail": voter,"survey_id" : controller.surveyId,});
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 5),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow('Voter Name:', voter.name ?? ""),
                  const SizedBox(height: 4),
                  _buildInfoRow('Relation Name:', voter.relationName ?? ""),
                  const SizedBox(height: 4),
                  _buildInfoRow('Epic Number:', voter.epicNumber ?? ""),
                  const SizedBox(height: 4),
                  _buildInfoRow('District:', voter.state ?? ""),
                  const SizedBox(height: 4),
                  _buildInfoRow('Assembly Constituency:', voter.assemblyConstituency ?? ""),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.topRight,
                  children: [
                    Image.asset(
                     ((voter.gender ?? "").toLowerCase()) == "f".toLowerCase() ? WOMAN_ICON: MAN_ICON,
                      color: Colors.black54,
                      width: 90,
                      height: 120,
                    ),
                    if ((voter.description ?? "").isNotEmpty)
                      Positioned(
                        right: -1.2,
                        top: 4,
                        child: GestureDetector(
                          onTap: () {
                            Get.toNamed(RouteName.VOTER_INFO_SCREEN,arguments: {"voter_detail": voter,"survey_id" : controller.surveyId, "update_info_flow" : true});
                          },
                          child: Container(
                           child: Image.asset(MESSAGE_ICON,
                           scale: 1.7),
                          ),
                        ),
                      ),
                  ],
                ),
                /*const SizedBox(height: 4),
                Text(
                  voter.id.toString(),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),*/
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label + ' ',
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.normal,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}

