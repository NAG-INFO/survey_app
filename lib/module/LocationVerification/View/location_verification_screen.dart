import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:survey_app/assets/asset_config.dart';
import '../../../navigations/route_navigation.dart';
import '../controller/location_verification_controller.dart';

class LocationVerificationScreen extends GetView<LocationVerificationController> {
  const LocationVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LocationVerificationController>(builder: (controller){
      //final LatLng _markerLatLng = LatLng(double.parse(locationData.latitude.toString()),double.parse(locationData.longitude.toString()))
      return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 15, top: 18,),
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
          ],
        ),
        body: controller.isapiLoaded ? Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '📍',
                    style: TextStyle(fontSize: 24),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'பின் (Pin) சரியான இடத்தில் உள்ளதா என்பதை உறுதிசெய்யவும்',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                height: Get.height / 2,
                padding: const EdgeInsets.only(left: 20,right: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: !controller.noLatLong ? GoogleMap(
                    onMapCreated: (mapCtrl) {
                      controller.mapController = mapCtrl;
                    },
                    initialCameraPosition: CameraPosition(
                      target: LatLng(
                        controller.lat ?? 13.0827, // Fallback to Chennai coordinates
                        controller.long ?? 80.2707,
                      ),
                      zoom: 14.0,
                    ),
                    markers: {
                      Marker(
                        markerId: MarkerId('myMarker'),
                        icon: controller.customMarker != null 
                          ? BitmapDescriptor.fromBytes(controller.customMarker)
                          : BitmapDescriptor.defaultMarker,
                        position: LatLng(
                          controller.lat ?? 13.0827, // Fallback to Chennai coordinates
                          controller.long ?? 80.2707,
                        ),
                        infoWindow: InfoWindow(title: 'நீங்கள் இங்கே இருக்கிறீர்கள்'),
                      ),
                    },
                  ) : Container(
                    child: Center(
                      child: Text("No location found!"),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Checkbox(
                    value: controller.isLocationConfirmed,
                    onChanged: (value) {
                      controller.isLocationConfirmed = value ?? false;
                      controller.update();
                    },
                  ),
                   Expanded(
                    child: !controller.noLatLong ?  Text(
                      'இடம் வெற்றிகரமாக உறுதிப்படுத்தப்பட்டது',
                      style: TextStyle(fontSize: 16),
                    ) : Text(
                      'தொடர ஏற்றுக்கொள்',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              SizedBox(
                height: 50,
                width: double.infinity,
                child: GestureDetector(
                  onTap: controller.isLocationConfirmed
                      ? () {
                    Get.toNamed(RouteName.QUESTION_CONFIRMATION, arguments: {
                      "start_time" : DateTime.now()
                    });
                      }
                      : null,
                  child: Container(
                    alignment: Alignment.center,
                    color: controller.isLocationConfirmed ?Colors.blue : Colors.grey,
                      child: const Text('கருத்துக்கணிப்பை தொடருங்கள்',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)),
                ),
              ),
            ],
          ),
        ) :const Center(child: CircularProgressIndicator()),
      );
    });
  }
}