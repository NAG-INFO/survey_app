
import 'dart:collection';

import 'package:get/get.dart';
import 'package:survey_app/apiservice/network_provider.dart';
import 'package:intl/intl.dart';
import '../../../apiservice/models/supervisor_access_response.dart';
import '../../../navigations/route_navigation.dart';

class SupervisionTopBarController extends GetxController {
  List<UserModel> userList = [];
  bool isLoading = true;
  SupervisorAccessResponse supervisorAccessResponse = SupervisorAccessResponse();
  @override
  void onInit() {
    getSupervisorAccessApi();
    super.onInit();
  }
  void closeButtonTap() {
    Get.offNamedUntil(
        RouteName.DASHBOARD_ROUTE, (route) => false);
  }

  getSupervisorAccessApi() {
    try{
      isLoading = true;
      update();
      NetworkProvider().getSupervisorAccessApi(
          onSuccess: (data) {
            if (data!= null) {
              supervisorAccessResponse = data;
              fetchUserList(supervisorAccessResponse);
            }
          },
          onError: (error){
            isLoading = false;
            update();

          });
    } catch(e) {
      //
    } finally{
      isLoading = false;
      update();
    }

  }
  void fetchUserList(SupervisorAccessResponse supervisorAccessResponse) async {
    final now = DateTime.now();
    supervisorAccessResponse.data?.forEach((ele){
      userList.add(
        UserModel(name: ele.user?.name.toString() ?? "", location: "${ele.user?.address.toString() ?? ""}, ${ele.user?.district ?? ""} ", lastSurvey: formatDateTime(now)),);
    });
    update();
  }
  String formatDateTime(DateTime dateTime) {
    final day = DateFormat('d').format(dateTime); // 25
    final month = DateFormat('MMMM').format(dateTime); // April
    final hour = DateFormat('h a').format(dateTime); // 2 PM
    return "$day $month $hour";
  }
}
class UserModel {
  final String name;
  final String location;
  final String lastSurvey;

  UserModel({required this.name, required this.location, required this.lastSurvey});
}
