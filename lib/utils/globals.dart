library globals;

import 'dart:ui';

import 'package:get/get.dart';
import 'package:survey_app/apiservice/models/login_response.dart';
import 'package:survey_app/apiservice/models/search_survey_response.dart';



// common color code
  int primary = 0xFFFF6633;
  int secondary = 0xFF333333;
  int background = 0xFF000000;
  int highContrast = 0xFFFFFFFF;
  int lowContrast = 0xFF999999;
  int fourth = 0xFFF7C6B7;
  dynamic fifth;
  int transparent = 0x00000000;
  int third = 0xFFEAEAEA;
  double customPopupOpacity = 1.0;
  int hyperLink = 0xFF007AFF;

  Color primaryColor = Color(primary);
  Color secondaryColor = Color(secondary);
  Color backgroundColor = Color(background);
  Color highContrastColor = Color(highContrast);
  Color lowContrastColor = Color(lowContrast);
  Color fourthColor = Color(fourth);
  Color fifthColor = fifth != null ? Color(fifth) : Color(fourth);
  Color transparentColor = Color(transparent);
  Color thirdColor = Color(third);
  Color hyperLinkColor = Color(hyperLink);

// Font Family
  String primaryFont = "LeagueGothic";
  String secondaryFont = "Roboto";
  String secondaryBoldFont = "RobotoBold";
//
loginResponseModel globalLoginresponse = loginResponseModel();
var currentPage = 0.obs;

String yesButton = "";
String noButton = "";
String continueText = "";

String loginScreenRightPollsText = "";
String loginScreenLocationAccessText = "";
String loginScreenTechnicalSupportText = "";
String loginScreenClickHereText = "";

String loginScreen2EnglishDescriptionText = "";
String loginScreen2TamilDescriptionText = "";
String loginScreen2ContactSupportText = "";

String otpScreenDescriptionText = "";
String otpScreenEnterOtpText = "";
String otpScreenResendOtpText = "";


String welcomeScreenDescriptionText = "";
String welcomeScreenLoginButtonText = "";
String welcomeScreenCheckboxDescriptionText = "";

String startSurveyScreen = "";
String startSurveyScreenAcceptTerms = "";
String startSurveyLabel = "";
String instruction1 = "";
String instruction2 = "";
String instruction3 = "";
String instruction4 = "";
String instruction5 ="";
String instruction6 ="";
String instruction7 = "";
String instruction8 = "";
String instruction9 = "";

String verifyPinLocation = "";
String googleMapLabel = "";
String locationVerifiedSuccess = "";
String continueSurveyPrompt = "";

String question1 = "";
String question2 = "";
String optionVeryGood = "";
String optionGood = "";
String optionAverage = "";
String optionVeryBad = "";
String question3 = "";
String nextButtonTitle = "";
String yesButtonTitle = "";
String noButtonTitle = "";
String answerQuestionsPrompt = "";

String exitSurvey = "";
String pleaseSpecify = "";
String continueSurvey = "";
String exitSurveyReasonPrompt = "";

String reasonRefusedToSpeak = "";
String reasonNotAvailable = "";
String reasonWrongOrDuplicate = "";
String reasonTechnicalIssue = "";
String reasonOther = "";



String surveyCompletedEn = "";
String surveyCompletedTa = "";
String backToDashboard = "";
String rightPolls = "";

String locationOffEn = "";
String locationOffTa = "";

String enableLocation = "";
String contactSupport = "";

String epicNo = "";
String name = "";
String constitunecy = "";
String constitunecyDiv = "";

dynamic surveyResponseId;
bool isFromManualVoter = false;
dynamic tempRespondentId;
dynamic nativeUserId;
dynamic nativeUserName;

String appStoreVersion = "";
String appStoreURL = "";
bool showPopup = false;

String appUpdateTitleText = "Update Available";
String appUpdateVersionDetailsText = "A new version of %s available. Please update to version %s now.";
String appUpdateCancelText = "CANCEL";
String appUpdateNowText = "UPDATE NOW";
bool isAppUpdateCancelButtonEnabled = true;

String? searchString;
States? selectedStateObject;
Zones? selectedZoneObject;
Constituencies? selectedConstituencyObject;
Divisions? selectedDivisionObject;

String contactNumber = "9042565144";



