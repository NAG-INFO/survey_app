import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:intl/intl.dart';
import 'package:survey_app/module/Dashboard/controller/dashboard_controller.dart';
import 'package:survey_app/navigations/route_navigation.dart';
import 'package:survey_app/assets/asset_config.dart';


import '../controller/supervision_top_bar_controller.dart';

class SupervisionTopBarScreen extends GetView<SupervisionTopBarController> {
  const SupervisionTopBarScreen({super.key});
  @override
  Widget build(BuildContext context) {
   return GetBuilder<SupervisionTopBarController>(builder: (controller){
     return WillPopScope(
       onWillPop: () async {
         Get.offNamedUntil(
             RouteName.DASHBOARD_ROUTE, (route) => false);
         return false;
       },
       child: Scaffold(
         appBar: AppBar(
           automaticallyImplyLeading: false,
           title: const Text("Users under your supervision",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),maxLines: 36,),
           actions: [
             Container(
               margin: const EdgeInsets.only(right: 15, top: 18,),
               child: GestureDetector(
                 onTap: controller.closeButtonTap,
                 child: Image.asset(
                   CLOSE_ICON,
                   color: Colors.black,
                   scale: 1.5,
                 ),
               ),
             ),
           ],
         ),
         body: controller.isLoading
             ? const Center(child: CircularProgressIndicator())
             : ListView.builder(
           padding: const EdgeInsets.all(12),
           itemCount: controller.supervisorAccessResponse.data?.length ??0,
           itemBuilder: (context, index) {
             final user = controller.supervisorAccessResponse.data?[index];
             String lastResponse = "";
             if (user?.latestSurveyResponse != null && user?.latestSurveyResponse["end_time"] != null) {
               DateTime dateTime = DateFormat("yyyy-MM-dd HH:mm:ss").parse(
                   user?.latestSurveyResponse["end_time"]);

               // Format it to "d MMMM h a" -> e.g., 10 June 9 AM
               lastResponse = DateFormat("d MMMM h a").format(dateTime);
             } else {
               lastResponse = "";
             }
             return UserCard(
               name: user?.user?.name,
               location: user?.levelNames ?? [],
               lastSurvey: lastResponse,
                id: user?.id
             );
           },
         ),
       ),
     );
   });
  }

 /* @override
  Widget underUserSuperVision(BuildContext context,SupervisionTopBarController controller) {
    return Row(
      children: [
        Icon(Icons.menu),
        const SizedBox(width: 8),
        const Text(
          "Users under your supervision",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const Spacer(),
        IconButton(icon: const Icon(Icons.close), onPressed: controller.onClose),
        UserCard(name: "",location: "",lastSurvey: "",)
      ],
    );
  }*/

Widget UserCard({name, location, lastSurvey, id}) {
  return Card(
    color: const Color(0xFFE6F0FB),
    margin: const EdgeInsets.symmetric(vertical: 6),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    child: InkWell(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 3.0),
                      child: Text(name ?? "",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: const Icon(Icons.location_on, size: 16, color: Colors.grey,),
                        ),
                        const SizedBox(width: 4),
                        location.length > 0 ? Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: location
                                .map<Widget>((loc) => Text(loc.trim(), style: const TextStyle(color: Colors.grey)))
                                .toList(),
                          ),
                        ) : Container(),

                      ],
                    ),
                  ]),
            ),
            lastSurvey != null && lastSurvey.isNotEmpty ? Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text("Last Survey",
                    style: TextStyle(fontSize: 12)),
                Text(lastSurvey ?? "",
                    style: const TextStyle(
                        fontWeight: FontWeight.w500, fontSize: 13)),
              ],
            ) : Container()
          ],
        ),
      ),
      onTap: () {
        Get.delete<DashboardController>();
        Get.toNamed(RouteName.DASHBOARD_ROUTE,arguments: {"name" : name, "surveyor_id": id});
      },
    ),
  );
}
}
/*class UserCard extends StatelessWidget {
  final String name;
  final String location;
  final String lastSurvey;

  const UserCard({
    required this.name,
    required this.location,
    required this.lastSurvey,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFE6F0FB),
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.location_on, size: 16, color: Colors.grey,),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(location,
                              style: const TextStyle(color: Colors.grey)),
                        ),
                      ],
                    ),
                  ]),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text("Last Survey",
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
                Text(lastSurvey,
                    style: const TextStyle(
                        fontWeight: FontWeight.w500, fontSize: 13)),
              ],
            )
          ],
        ),
      ),
    );
  }
}*/
