import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:survey_app/module/LocationOff/View/Location_off_creen.dart';
import 'package:survey_app/module/Voter_details/view/Voter_information_screen.dart';
import 'package:survey_app/module/login/view/login_view.dart';
import 'package:survey_app/module/select_survey/view/select_survey.dart';
import 'package:survey_app/module/search_view/view/search_view.dart';
import 'package:survey_app/module/user_list/view/user_list.dart';
import 'package:survey_app/module/welcome/view/welcome_screen.dart';

import '../module/Dashboard/view/dashboard_screen.dart';
import '../module/LocationVerification/View/location_verification_screen.dart';
import '../module/MenuScreen/view/side_menu_screen.dart';
import '../module/QuestionConfirmation/view/question_confirmation_screen.dart';
import '../module/StartSurvey/view/start_survey_screen.dart';
import '../module/SupervisionTopBar/view/supervision_top_bar_screen.dart';
import '../module/searchSurvey/view/search_survey_view.dart';
import 'binding.dart';

abstract class RouteName {
  static const LOGIN_ROUTE = '/login';
  static const START_SURVEY = '/startSurvey';
  static const QUESTION_CONFIRMATION = '/questionConfirmation';
  static const SEARCH_SURVEY = '/searchSurvey';
  static const LOCATION_VERIFICATION = '/locationVerification';
  static const LOCATION_OFF_SCREEN = '/locationOffScreen';
  static const VOTER_INFO_SCREEN = '/voterInformationScreen';
  static const SUPERVISION_TOP_BAR_SCREEN = '/supervisionTopBarScreen';
  static const WELCOME_SCREEN_ROUTE = '/welcome';
  static const DASHBOARD_ROUTE = '/dashboard';
  static const SURVEY_SELECT_ROUTE = '/survey_select';
  static const USER_LIST_ROUTE = '/user_list';
  static const SEARCH_VIEW = '/search_view';
  static const SIDE_MENU_VIEW = '/side_menu';

}

class RouteCollection {
  static final routeCollections = [
    GetPage(
      name: RouteName.QUESTION_CONFIRMATION,
      page: () =>  QuestionInformationScreen(),
      binding: QuestionsConfirmationBindings(),
    ),
    GetPage(
      name: RouteName.SEARCH_SURVEY,
      page: () =>  SearchSurveyScreen(),
      binding: SearchSurveyBindings(),
    ),
    GetPage(
      name: RouteName.START_SURVEY,
      page: () =>  StartSurveyScreen(),
      binding: StartSurveyBindings(),
    ),
    GetPage(
      name: RouteName.LOCATION_VERIFICATION,
      page: () =>  LocationVerificationScreen(),
      binding: LocationVerificationBindings(),
    ),
    GetPage(
      name: RouteName.LOCATION_OFF_SCREEN,
      page: () =>  LocationOffScreen(),
      binding: LocationOffScreenBindings(),
    ),
    GetPage(
      name: RouteName.LOGIN_ROUTE,
      page: () =>  LoginFlowView(),
      binding: LoginScreenBindings(),
    ),
    GetPage(
      name: RouteName.WELCOME_SCREEN_ROUTE,
      page: () =>  WelcomeScreen(),
      binding: WelcomeScreenBindings(),
    ),
    GetPage(
      name: RouteName.DASHBOARD_ROUTE,
      page: () => dashboardView(),
      binding: DashboardScreenBindings(),
    ),
    GetPage(
      name: RouteName.SURVEY_SELECT_ROUTE,
      page: () => surveySelectionview(),
      binding: SurveySelectBinding(),
    ),
    GetPage(
      name: RouteName.USER_LIST_ROUTE,
      page: () => UserListScreen(),
      binding: UserListBinding(),
    ),
    GetPage(
      name: RouteName.VOTER_INFO_SCREEN,
      page: () =>  VoterInformationScreen(),
      binding: VoterInfoScreenBindings(),
    ),
    GetPage(
      name: RouteName.SUPERVISION_TOP_BAR_SCREEN,
      page: () =>  SupervisionTopBarScreen(),
      binding: SupervisionTopBarBinding(),
    ),
    GetPage(
      name: RouteName.SEARCH_VIEW,
      page: () =>  SearchScreen(),
      binding: SearchViewBinding(),
    ),
    GetPage(
      name: RouteName.SIDE_MENU_VIEW,
      page: () =>  MenuScreen(),
      binding: SideMenuBinding(),
    ),
  ];
}
