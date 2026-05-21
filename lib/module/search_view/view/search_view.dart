import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:survey_app/apiservice/models/search_survey_response.dart';
import 'package:survey_app/assets/asset_config.dart';
import 'package:survey_app/module/search_view/controller/search_view_controller.dart';
import 'package:survey_app/module/user_list/controller/user_list_controller.dart';
import 'package:survey_app/navigations/route_navigation.dart';
import 'package:survey_app/utils/globals.dart' as globals;

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});
  
  @override Widget build(BuildContext context) {
    return GetBuilder<SearchViewController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          resizeToAvoidBottomInset: false,
          body: controller.isApiLoaded ? SingleChildScrollView(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      width: Get.width,
                      alignment: Alignment.centerRight,
                      padding: EdgeInsets.all(5),
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Image.asset(
                          CLOSE_ICON,
                          color: Colors.black,
                          scale: 1.5,
                        ),
                      ),
                    ),
                    SizedBox(height: Get.height * 0.06),
                    TextField(
                      onChanged: (value) => controller.searchText = value,
                      controller: controller.SearchTextController,
                      decoration: const InputDecoration(
                        hintText: 'Search with Name / EPIC Number',
                        suffixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField(
                      value: globals.selectedStateObject ?? controller.selectedStateObject ?? null,
                      icon: const SizedBox.shrink(), // ✅ Hides the default dropdown arrow
                      items: controller.searchSurveyResponseData.states!.map((state) {
                        return DropdownMenuItem(
                          value: state,
                          child: Text(state.name ?? ""),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          controller.selectedState = value.id!.toString();
                          controller.selectedStateObject = value;
                          controller.update();
                        }
                      },
                      decoration: InputDecoration(
                        labelText: 'Select State',
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Image.asset(DROPDOWN_ICON,
                          height: 5,width: 5,),
                        ),   border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField(
                      value: globals.selectedZoneObject ?? controller.selectedZoneObject ?? null,
                      icon: const SizedBox.shrink(),
                      items: controller.searchSurveyResponseData.zones!.map((Zones zone) {
                        return DropdownMenuItem(
                          value: zone,
                          child: Text(zone.name ?? ""),
                        );
                      }).toList(),
                      onChanged: (Zones? value) {
                        if (value != null) {
                          controller.selectedZone = value.id!.toString();
                          controller.selectedZoneObject = value;
                          controller.update();
                        }
                      },
                      decoration: InputDecoration(
                        labelText: 'Select Zone',
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Image.asset(DROPDOWN_ICON,
                            height: 5,width: 5,),
                        ),   border: const OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    DropdownButtonFormField(
                      value: globals.selectedConstituencyObject ?? controller.selectedConstituencyObject ?? null,
                      icon: const SizedBox.shrink(),
                      items: controller.searchSurveyResponseData.constituencies!.map((constituency) {
                        return DropdownMenuItem(
                          value: constituency,
                          child: Text(constituency.name ?? ""),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          controller.selectedConstituency = value.id!.toString();
                          controller.selectedConstituencyObject = value;
                          controller.update();
                        }
                      },
                      decoration: InputDecoration(
                        labelText: 'Select Constituency',
                        border: const OutlineInputBorder(),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Image.asset(DROPDOWN_ICON,
                            height: 5,width: 5,),
                      ),
                      )
                    ),
                    const SizedBox(height: 20),

                    DropdownButtonFormField(
                      value: globals.selectedDivisionObject ?? controller.selectedDivisionObject ?? null,
                      icon: const SizedBox.shrink(), // ✅ Hides the default dropdown arrow

                      items: controller.searchSurveyResponseData.divisions!.map((divisions) {
                        return DropdownMenuItem(
                          value: divisions,
                          child: Text(divisions.name ?? ""),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null)  {
                          controller.selectedConstituencyZone = value.id.toString();
                          controller.selectedDivisionObject = value;
                          controller.update();
                        } //
                      },
                      decoration: InputDecoration(
                        labelText: 'Select Constituency Zone',
                        border: const OutlineInputBorder(),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Image.asset(DROPDOWN_ICON,
                            height: 5,width: 5,),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Start Search Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () async {
                          /*Get.back();
                          Future.delayed(Duration(milliseconds: 300), () async {
                            await UserListController().loadVoters(searchString:controller.searchText,zones:  controller.selectedZone,constituencies: controller.selectedConstituency,
                                divisions: controller.selectedConstituencyZone,surveyId: controller.surveyId);
                          });*/
                          globals.searchString = controller.searchText == null ? globals.searchString : controller.searchText ?? null;
                          //globals.selectedStateObject = controller.selectedStateObject;
                          globals.selectedZoneObject = controller.selectedZoneObject == null ? globals.selectedZoneObject : controller.selectedZoneObject ?? null;
                          globals.selectedConstituencyObject = controller.selectedConstituencyObject == null ? globals.selectedConstituencyObject : controller.selectedConstituencyObject ?? null;
                          globals.selectedDivisionObject = controller.selectedDivisionObject == null ? globals.selectedDivisionObject : controller.selectedDivisionObject ?? null;

                         Get.delete<UserListController>();
                          Get.offNamed(RouteName.USER_LIST_ROUTE,arguments: {
                            "search_string": globals.searchString,
                            "zones": globals.selectedZoneObject?.id,
                            "constituency": globals.selectedConstituencyObject?.id,
                            "selected_constituency_zone": globals.selectedDivisionObject?.id,
                            "survey_id" :controller.surveyId
                          });
                         /* Get.until((route) {
                            if (route.settings.name == RouteName.USER_LIST_ROUTE) {
                              return true;
                            } else {
                              return false;
                            }
                          });*/
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                        child: const Text(
                          'Start Search',
                          style: TextStyle(fontSize: 18,color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ) : Center(
            child: CircularProgressIndicator(),
          ) ,
        );
      }
    );
  }
}
