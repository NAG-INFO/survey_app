import 'package:get/get.dart';
import 'package:survey_app/module/Dashboard/controller/dashboard_controller.dart';
import 'package:survey_app/module/Voter_details/Controller/voter_information_controller.dart';
import 'package:survey_app/module/LocationVerification/controller/location_verification_controller.dart';
import 'package:survey_app/module/login/controller/login_screen_controller.dart';
import 'package:survey_app/module/select_survey/controller/select_survey_controller.dart';
import 'package:survey_app/module/search_view/controller/search_view_controller.dart';
import 'package:survey_app/module/user_list/controller/user_list_controller.dart';
import 'package:survey_app/module/welcome/Controller/welcome_screen_controller.dart';

import '../module/LocationOff/Controller/location_off_controller.dart';
import '../module/MenuScreen/controller/side_menu_controller.dart';
import '../module/QuestionConfirmation/controller/questions_confirmation_controller.dart';
import '../module/StartSurvey/controller/start_survey_controller.dart';
import '../module/SupervisionTopBar/controller/supervision_top_bar_controller.dart';
import '../module/searchSurvey/controller/search_survey_controller.dart';

class QuestionsConfirmationBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => QuestionConfirmationController());
  }

}
class SearchSurveyBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SearchSurveyController());
  }

}
class StartSurveyBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StartSurveyController());
  }
}
class LocationVerificationBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LocationVerificationController());
  }
}
class LocationOffScreenBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LocationOffController());
  }
}
class VoterInfoScreenBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VoterInformationController());
  }
}
class LoginScreenBindings extends Bindings {
  @override
  void dependencies() {
  Get.lazyPut(() => LoginFlowController());
  }
}
class WelcomeScreenBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WelcomeScreenController());
  }
}
class DashboardScreenBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DashboardController());
  }
}
class SurveySelectBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SurveySelectionController());
  }
}
class UserListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UserListController());
  }
}
class SearchViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SearchViewController());
  }
}
class SupervisionTopBarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SupervisionTopBarController());
  }
}
class SideMenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SideMenuController());
  }
}