import 'dart:async';
import 'dart:collection';
import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:survey_app/apiservice/network_provider.dart';
import 'dart:ui' as ui;

import '../../../assets/asset_config.dart';

class LocationVerificationController extends GetxController with WidgetsBindingObserver{
  bool isLocationConfirmed = false;
  bool isapiLoaded = false;
  bool noLatLong = false;
  Location location = Location();
  late GoogleMapController mapController;
  double? lat;
  double? long;
  late Uint8List customMarker;
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // TODO: implement didChangeAppLifecycleState
    super.didChangeAppLifecycleState(state);
  }
  @override
  Future<void> onInit() async {
    super.onInit();
    isLocationConfirmed = false;
    updateUserLocation();
    //isapiLoaded = true;
  }

  updateUserLocation() async {
    try {
      /// Slight delay to prevent UI hang on iOS
      await Future.delayed(Duration(milliseconds: 300));
      
      // Check location permissions first
      bool serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await location.requestService();
        if (!serviceEnabled) {
          print("Location services are disabled");
          // Set default coordinates for simulator/fallback
          lat = 13.0827; // Chennai coordinates
          long = 80.2707;
          // Initialize custom marker
          customMarker = await getBytesFromAsset(
            path: PIN_ICON,
            width: Get.mediaQuery.devicePixelRatio >= 3.0 ? 130 : 85,
          );
          isapiLoaded = true;
          noLatLong = true;
          update();
          return;
        }
      }

      PermissionStatus permissionGranted = await location.hasPermission();
      if (permissionGranted == PermissionStatus.denied || 
          permissionGranted == PermissionStatus.deniedForever) {
        permissionGranted = await location.requestPermission();
        if (permissionGranted != PermissionStatus.granted) {
          print("Location permission not granted");
          // Set default coordinates for simulator/fallback
          lat = 13.0827; // Chennai coordinates
          long = 80.2707;
          // Initialize custom marker
          customMarker = await getBytesFromAsset(
            path: PIN_ICON,
            width: Get.mediaQuery.devicePixelRatio >= 3.0 ? 130 : 85,
          );
          isapiLoaded = true;
          noLatLong = true;
          update();
          return;
        }
      }

      // Add timeout to location.getLocation()
      var locationData = await location.getLocation().timeout(
        Duration(seconds: 10), // 10 second timeout
        onTimeout: () {
          noLatLong = true;
          update();
          throw TimeoutException('Location request timed out');
        },
      );
      
      print('Latitude: ${locationData.latitude}');
      print('Longitude: ${locationData.longitude}');
      lat = locationData.latitude;
      long = locationData.longitude;
      
      Map<String, dynamic> queryMap = HashMap();
      queryMap.putIfAbsent("latitude", () => locationData.latitude.toString());
      queryMap.putIfAbsent("longitude", () => locationData.longitude.toString());
      queryMap.putIfAbsent("android_device_id", () => "test");
      queryMap.putIfAbsent("ios_device_id", () => "test");
      
      NetworkProvider().updateLocation(
        requestBody: queryMap,
        onSuccess: (data) async {
          isapiLoaded = true;
          customMarker = await getBytesFromAsset(
            path: PIN_ICON,
            width: Get.mediaQuery.devicePixelRatio >= 3.0 ? 130 : 85,
          );
          update();
        },
        onError: (error) {
          print("API error: $error");
          isapiLoaded = true;
          update();
        },
      );
    } catch (e) {
      print("Exception in updateUserLocation: $e");
      // Set default coordinates for simulator/fallback
      lat = 13.0827; // Chennai coordinates
      long = 80.2707;
      // Initialize custom marker
      try {
        customMarker = await getBytesFromAsset(
          path: PIN_ICON,
          width: Get.mediaQuery.devicePixelRatio >= 3.0 ? 130 : 85,
        );
      } catch (markerError) {
        print("Error loading custom marker: $markerError");
        // If marker fails, we'll handle it in the UI
      }
      isapiLoaded = true;
      update();
    }
  }

  Future<Uint8List> getBytesFromAsset(
      {required String path, required int width}) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(),
        targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
  }
}