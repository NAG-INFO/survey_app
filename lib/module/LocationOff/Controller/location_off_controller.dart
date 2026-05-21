
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:location/location.dart';
import 'package:survey_app/utils/globals.dart';

import '../../../apiservice/network_provider.dart';

class LocationOffController extends GetxController with WidgetsBindingObserver{
bool isLocationEnable = true;
TextEditingController epicController = TextEditingController();
TextEditingController nameController = TextEditingController();
TextEditingController constituencyController = TextEditingController();
TextEditingController constituencyDivisionController = TextEditingController();
bool isFromManualVoterLocal = false;
dynamic constituencyDivisionResponse;
dynamic constituencyResponse;
String? selectedDivisionId;
String? selectedConstituencyId;
bool isApiLoaded = false;
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);
  }
  @override
  void onInit() async {
    // checkLocationAccess();
    super.onInit();
    if (isFromManualVoter) {
      isFromManualVoterLocal = isFromManualVoter;
      await getConstituencyData();
    }
  }

getConstituencyDivisionData(id) async {
  await NetworkProvider().getUserConstituencyDivision(
      queryParams: {"constituency_id" : id},
      onError: (error){
        isApiLoaded = true;
        update();
      },onSuccess: (data) {
        isApiLoaded = true;
        constituencyDivisionResponse = data;
        update();
    print("Data ${constituencyDivisionResponse.toString()}");
  });
}

getConstituencyData() async {
  await NetworkProvider().getUserConstituency(
      onError: (error){
        isApiLoaded = true;
        update();
      },onSuccess: (data) {
    isApiLoaded = true;
    constituencyResponse = data;
    update();
    print("Data ${constituencyDivisionResponse.toString()}");
  });
}

 checkLocationAccess() async {
  Location location = Location();
  bool serviceEnabled = await location.serviceEnabled();
  if (!serviceEnabled) {
    serviceEnabled = await location.requestService();
    if (!serviceEnabled) {
      isLocationEnable = false;
      update();
      return isLocationEnable;
    }
  }

  PermissionStatus permissionGranted = await location.hasPermission();
  if (permissionGranted == PermissionStatus.denied) {
    permissionGranted = await location.requestPermission();
    if (permissionGranted != PermissionStatus.granted) {
      print("Location permission not granted");
      isLocationEnable = false;
      update();
      return isLocationEnable;
    }
  }

  return isLocationEnable; // Location access is granted and service is enabled
}
}