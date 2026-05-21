import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class WelcomeScreenController extends GetxController {
  final RxBool acceptTerms = false.obs;

  final List<String> securityItems = [
    'நீங்கள் அங்கீகாரம் பெற்ற நபர்',
    'தவறான தகவல் வழங்க வேண்டாம்',
    'வேலை நேரத்தில் மட்டும் பயன்படுத்தவும்',
    'Powerbank வைத்திருக்கவும்',
    'Login விவரங்களை பகிர வேண்டாம்',
    'ஒரே நபர் ஒரே சாதனத்தில் login செய்யவும்',
    'GPS இயக்கத்தில் இருக்க வேண்டும்',
    'தரவுகள் மற்றும் தனியுரிமை பாதுகாக்கவும்',
    'செயலிலை update செய்து வைத்திருக்கவும்',
  ];

  void toggleTerms(bool? value) {
    acceptTerms.value = value ?? false;
  }

}