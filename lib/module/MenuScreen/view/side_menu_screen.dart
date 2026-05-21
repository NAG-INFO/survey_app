
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:survey_app/assets/asset_config.dart';
import 'package:survey_app/navigations/route_navigation.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../utils/common_utils.dart';
import '../controller/side_menu_controller.dart';
import 'package:survey_app/utils/globals.dart' as globals;

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final SideMenuController controller = Get.put(SideMenuController());

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: Get.width * 0.7,
      child: Scaffold(
      appBar: AppBar(
        title: const Text("Menu"),
      ),
      body:  Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(0.0),
                child: Column(
                    children: [
                      _buildMenuCard(
                        image: SUPER_VISOR_ICON,
                        title: "Supervisor Access",
                        onTap: () {
                          Get.back();
                          Get.toNamed(RouteName.SUPERVISION_TOP_BAR_SCREEN);
                        },
                      ),
                      _buildMenuCard(
                        image: LOG_OUT_ICON,
                        title: "Logout App",
                        onTap: () {
                          Get.back();
                          controller.logOutAlert("ATTENTION", "Are you sure you want to log out?", "OK", "CANCEL");
                        },
                      ),
                      _buildMenuCard(
                        image: CONTACT_ICON,
                        title: "Contact Support",
                        onTap: () {
                          makePhoneCall(globals.contactNumber);
                        },
                      ),
                    ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 20.0),
              child: Column(
                children: [
                  Icon(Icons.check_circle_outline, color: Colors.blue),
                  Text(
                    "Right Polls",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "© Right Polls India. Owned\nand Operated by Right Polls",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required String image,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Card(
        color: Colors.blue.shade50,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: Center(
          child: Row(
           mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                alignment: Alignment.topLeft,
                child: Image.asset(
                  image,
                  alignment: Alignment.topLeft,
                  height: 30,
                  width: 30,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                alignment: Alignment.topLeft,
                child: Text(
                  title,
                  textAlign: TextAlign.left,
                  style: const TextStyle(fontSize :16,fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      throw 'Could not launch $launchUri';
    }
  }
}
