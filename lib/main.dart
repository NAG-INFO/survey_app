import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:survey_app/apiservice/models/login_response.dart';
import 'package:survey_app/utils/app_update/src/upgrader.dart';
import 'package:survey_app/utils/globals.dart';
import 'package:survey_app/utils/localization_service.dart';
import 'package:survey_app/utils/preference_manager.dart';

import 'navigations/route_navigation.dart';
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    // You can also send this to Firebase or log it
  };

  await runZonedGuarded(() async {
    await Get.putAsync(() => LocalizationService().init());
    await Get.putAsync(() => SharedPreferenceUtils.init());

    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    runApp(MyApp());
  }, (error, stackTrace) {
    // You can log or report this error to a crash reporting service
    debugPrint('Uncaught error: $error');
  });
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown
  ]);
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _MyAppState();
}


class _MyAppState extends State<MyApp> {

  @override
  void initState() {
    Upgrader().initialize();
    assignValueForStrings();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: getScreen(),
      getPages: RouteCollection.routeCollections,
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.rightToLeft,
      useInheritedMediaQuery: true,
      routingCallback: (routing) {},
      translations: Get.find<LocalizationService>(),
      fallbackLocale: Get.find<LocalizationService>().fallbackLocale,
      locale: const Locale('ta', 'IN'),
      builder: (context, child) {
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(
            textScaleFactor: 1.0),
        child: child!,
      );
    },
    );
  }

  // Need to change the route based on login status
  String getScreen() {
    String? loginDetails = SharedPreferenceUtils.getString("login_details");
    if (loginDetails != null && loginDetails.isNotEmpty) {
      var decodedJson = jsonDecode(loginDetails);
      globalLoginresponse = loginResponseModel.fromJson(decodedJson);

      if ((globalLoginresponse.token ?? "").isNotEmpty) {
        nativeUserId = globalLoginresponse.user!.id;
        nativeUserName = globalLoginresponse.user!.name;
        return RouteName.DASHBOARD_ROUTE;
      }
    }
    return RouteName.LOGIN_ROUTE;
  }

  assignValueForStrings() {
    yesButton = "yes_button_text";
    noButton = "no_button_text";
    continueText = "continue_button_text";

    loginScreenRightPollsText = "login_screen_right_polls_text";
    loginScreenLocationAccessText = "login_screen_location_allow_description_text";
    loginScreenTechnicalSupportText = "login_screen_for_technical_support_text";
    loginScreenClickHereText = "login_screen_click_here_text";

    loginScreen2EnglishDescriptionText = "login_screen_english_description_text";
    loginScreen2TamilDescriptionText = "login_screen_tamil_description_text";
    loginScreen2ContactSupportText = "login_screen_contact_support_text";

    otpScreenDescriptionText = "otp_screen_description_text";
    otpScreenEnterOtpText = "otp_screen_enter_otp_text";
    otpScreenResendOtpText = "otp_screen_resend_otp_text";

    welcomeScreenDescriptionText = "welcome_screen_description_text";
    welcomeScreenLoginButtonText = "welcome_screen_login_button_text";
    welcomeScreenCheckboxDescriptionText = "welcome_screen_checkbox_description_text";


    startSurveyScreen = "start_survey_title";
    startSurveyScreenAcceptTerms = "accept_terms_label";
    startSurveyLabel = "start_survey_button";
    instruction1 = "instruction_1";
     instruction2 = "instruction_2";
     instruction3 = "instruction_3";
     instruction4 = "instruction_4";
     instruction5 = "instruction_5";
     instruction6 = "instruction_6";
     instruction7 = "instruction_7";
     instruction8 = "instruction_8";
     instruction9 = "instruction_9";

     verifyPinLocation = "verify_pin_location";
     googleMapLabel = "google_map_label";
     locationVerifiedSuccess = "location_verified_success";
     continueSurveyPrompt = "continue_survey_prompt";

     question1 = "question_1";
     question2 = "question_2";
     optionVeryGood = "option_very_good";
     optionGood = "option_good";
     optionAverage = "option_average";
     optionVeryBad = "option_very_bad";
     question3 = "question_3";
     nextButtonTitle = "next_button_title";
     yesButtonTitle = "yes_button_title";
     noButtonTitle = "no_button_title";
     answerQuestionsPrompt = "answer_questions_prompt";

     exitSurvey = "exit_survey";
     pleaseSpecify = "please_specify";
     continueSurvey = "continue_survey";
     exitSurveyReasonPrompt = "exit_survey_reason_prompt";

     reasonRefusedToSpeak = "reason_refused_to_speak";
     reasonNotAvailable = "reason_not_available";
     reasonWrongOrDuplicate = "reason_wrong_or_duplicate";
     reasonTechnicalIssue = "reason_technical_issue";
     reasonOther = "reason_other";

     surveyCompletedEn = "survey_completed_en";
     surveyCompletedTa = "survey_completed_ta";
     backToDashboard = "back_to_dashboard";
     rightPolls = "right_polls";

     locationOffEn = "location_off_en";
     locationOffTa = "location_off_ta";

     enableLocation = "enable_location";
     contactSupport = "contact_support";
     epicNo = "EPIC Number  ";
     name = "Name";
     constitunecy = "Constituency";
     constitunecyDiv = "Constituency Division";


  }
}
