

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:location/location.dart';
import 'package:survey_app/apiservice/network_provider.dart';
import 'package:survey_app/utils/common_utils.dart';
import 'package:survey_app/utils/globals.dart';

import '../../../apiservice/models/start_survey_error_model.dart';
import '../../../apiservice/models/submit_response_model.dart';
import '../../../navigations/route_navigation.dart';
import '../../../utils/alert_dialog.dart';
import '../../StartSurvey/controller/start_survey_controller.dart';

class QuestionConfirmationController extends GetxController with WidgetsBindingObserver{
  Map<int, TextEditingController> descriptiveTextField = {};
  int currentSectionIndex = 0;
   List<Question> questions1 = [];
  List<Question> missedQuestions = [];
  List<QuestionResponse> submitQuestions = [];
  List<Options>? options;
  // List<Sections>? sections;
  Sections? sections;
  List<Questions>? questions;
  bool confirmChecked = false;
  bool isNextButtonTap = false;
  Map<dynamic,int> count = {};
  Map<dynamic,dynamic> isOptionSelectedAlready = {};
  DateTime? now = DateTime.now();
  DateTime? startTime;
  DateTime? endTime;
  Location location = Location();
  final PageController pageController = PageController();
  final ScrollController scrollController = ScrollController();

  Map<String, Options?>? selectedOption = {};
  getQuestionResponseModel startSurveyResponseModel = getQuestionResponseModel();

  Map<String, SectionResponse> responseMap = {};

  Map<int, bool> isSubQuestion = {};
  Map<int, int> isSubQuestionCount = {};


  Map<int, dynamic> answers = {};

  String lat = "";
  String long = "";


  Map<dynamic, List<SubQuestionResponse>> subQuestions = {};

  bool isFillAll = false;

  Map<dynamic,dynamic> questionPattern = {};

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async{
    super.didChangeAppLifecycleState(state);
    /*if(state == AppLifecycleState.resumed){
      Location location = Location();
      bool serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled){
        showLocationAlert("","Please enable location services and grant location permission to continue.","ok");
      }
    }*/
  }
  @override
  void onInit() {
    WidgetsBinding.instance.addObserver(this);
    var arguments = Get.arguments;
   if(arguments != null){
     if(arguments["start_time"] != null){
       startTime = arguments["start_time"];
     }
   }
    confirmChecked = false;
    answers = {};
    checkLoc();
    callAPi();
    super.onInit();
  }
  @override
  void onClose() {
    super.onClose();
    WidgetsBinding.instance.removeObserver(this);
  }
  checkLoc() async {
     getLatLong();
  }
  callAPi()async {
    await getSurveyQuestions();
  }
  Future<void> getSurveyQuestions() async {

    NetworkProvider().getSurveyQuestion(
        onSuccess: (data)
        {
          if(data != null){
            startSurveyResponseModel = data;
            getQuestion(startSurveyResponseModel);
            fetQuestions(sections!,currentSectionIndex);
          }
          update();
        },
        onError: (error){
    });
  }

  getQuestion(getQuestionResponseModel startSurveyResponseModel) {
    print("currentSectionInde:x $currentSectionIndex");
    final currentSection = startSurveyResponseModel.data?.sections?[currentSectionIndex];
    sections = currentSection;
    update();
  }

  fetQuestions(Sections section, int sec)
  {
    int quesNum = 0;
    questions1 = [];
   if (section.questions!.isNotEmpty) {
     section.questions?.forEach((opt){
       quesNum++;
       //count["${currentSectionIndex}_${opt.id}_0"] = 0;
       if (opt.questionType =="yes_no") {
         questions1.add(
             Question(
               quesNum: quesNum,
               questionText: "${quesNum}. ${opt.questionTextTamil ?? " "}",
               type: QuestionType.yesNo,
               optionsList: opt.options,
               questionId: opt.id,
               sec: currentSectionIndex,
               mainQuestionId: opt.mainQuestionId
             ));
         /*if (opt.options!.length > 0 ) {
           for (int i = 0; i < opt.options!.length; i++) {
             if (opt.options![i].subQuestions!.isNotEmpty) {
               for (int j = 0; j < opt.options![i].subQuestions!.length; j++) {
                 if (opt.options![i].subQuestions![j].questionType ==
                     "descriptive") {
                   questions1.add(
                     Question(
                       quesNum: quesNum,
                       questionText:
                       opt.options![i].subQuestions![j].questionTextTamil ?? "",
                       type: QuestionType.descriptive,
                         optionsList: opt.options,
                         questionId: opt.id
                     ),);
                 } else if (opt.options![i].subQuestions![j].questionType ==
                     "predefined_answers") {
                   questions1.add(
                     Question(
                       quesNum: quesNum,
                       questionText:
                       opt.options![i].subQuestions![j].questionTextTamil ?? "",
                       type: QuestionType.dropdown,
                         questionId: opt.id,
                       options: opt.options![i].subQuestions![j].options!.map((
                           optname) => optname.optionTextTamil).toList(),
                       optionsList:  opt.options![i].subQuestions![j].options,
                       sec: currentSectionIndex
                     ),);
                 } else if (opt.options![i].subQuestions![j].questionType ==
                     "yes_no") {
                   questions1.add(
                     Question(
                       quesNum: quesNum,
                       questionText:
                       opt.options![i].subQuestions![j].questionTextTamil ?? "",
                       type: QuestionType.yesNo,
                         optionsList: opt.options,
                         questionId: opt.id
                     ),);
                 }
               }
             }
           }
         }*/
       } else if (opt.questionType =="predefined_answers"){
        selectedOption!["${sec.toString()}_${opt.id.toString()}"] = null;
         questions1.add(
           Question(quesNum: quesNum,
             questionText:
             "${quesNum}. ${opt.questionTextTamil ?? " "}",
             type: QuestionType.dropdown,
             optionsList: opt.options,
               questionId: opt.id,
             options: opt.options!.map((optname) => optname.optionTextTamil).toList(),
             sec: currentSectionIndex,
               mainQuestionId: opt.mainQuestionId
           ),
         );
         // checkNestedQuestions(opt.options);
       }
       else if (opt.questionType =="descriptive"){
         questions1.add(
           Question(
             quesNum: quesNum,
             questionText:
             "${quesNum}. ${opt.questionTextTamil ?? " "}",
             type: QuestionType.descriptive,
               questionId: opt.id,
             sec: currentSectionIndex,
               mainQuestionId: opt.mainQuestionId
           ),);
       }
     });
     update();
   }
  }

  String formatDateToNoon(String dateTimeString) {
    // Parse the input string to a DateTime object
    DateTime original = DateTime.parse(dateTimeString);

    // Replace time with 12:00:00
    DateTime updated = DateTime(original.year, original.month, original.day, 12, 0, 0);

    // Format it to string
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(original);
  }
   checkNestedQuestions (dynamic opt,int quesNum,index,questIdMain,sec,mainQuesId) {
     //count["${sec}_${questIdMain}"] = 0;
     int temp = count[mainQuesId.toString()+"_"+questIdMain.toString()] =  count[mainQuesId.toString()+"_"+questIdMain.toString()] != null ? count[mainQuesId.toString()+"_"+questIdMain.toString()]! : 0;
     if(temp > 0 && ( isOptionSelectedAlready != null && isOptionSelectedAlready[questIdMain] != opt.optionTextTamil)) {
       for (int i =0 ; i< count[mainQuesId.toString()+"_"+questIdMain.toString()]!; i++){
         int tempIndex = index + 1;
         questions1[tempIndex].answerText = null;
         questions1.removeAt(tempIndex);


        /* if (opt.subQuestions!.isNotEmpty) {
           for (int j = 0; j < opt.subQuestions!.length; j++) {
             int temp1 = count[mainQuesId.toString()+"_"+opt.subQuestions![j].id.toString()] != null ? count[mainQuesId.toString()+"_"+opt.subQuestions![j].id.toString()]! : 0;
             if ( temp1> 0) {
               questions1.removeAt(index+1);
             }
           }
         }*/
       }
       count[mainQuesId.toString()+"_"+questIdMain.toString()] = 0;
       List keysToRemove = count.keys.toList();
       dynamic tempKey;
       for (int i = 1; i < keysToRemove.length - 1; i++) {

         List<String> currentParts = keysToRemove[i].split('_');
         List<String> nextParts = keysToRemove[i + 1].split('_');

         String currentRight = currentParts[1]; // child of current
         String nextLeft = nextParts[0];       // parent of next
         if (int.parse(currentParts[0]) >= int.parse(mainQuesId.toString()) && int.parse(currentParts[1]) >= int.parse(questIdMain.toString()) ) {
           if (currentRight == nextLeft) {
             print(
                 "✅ Match: $currentRight == $nextLeft between '${keysToRemove[i]}' and '${keysToRemove[i +
                     1]}'");
             int temp = count[keysToRemove[i]] != null
                 ? count[keysToRemove[i]]!
                 : 0;
             if (temp > 0) {
               questions1.removeAt(index + 1);
               count[keysToRemove[i]] = 0;
             }
           } else {
             print(
                 "❌ Mismatch: $currentRight != $nextLeft between '${keysToRemove[i]}' and '${keysToRemove[i +
                     1]}'");
           }
         }

       }
     }
     if (opt!.  subQuestions != null && opt!.subQuestions!.isNotEmpty) {
       isOptionSelectedAlready[questIdMain] = opt!.optionTextTamil;
       for (int j = 0; j < opt!.subQuestions!.length; j++) {
         int temp = count[mainQuesId.toString()+"_"+questIdMain.toString()] != null ? count[mainQuesId.toString()+"_"+questIdMain.toString()]! : 0;
         count[mainQuesId.toString()+"_"+questIdMain.toString()] = temp + 1;
         if (opt!.subQuestions![j].questionType ==
             "descriptive" && opt!.subQuestions![j].pivot!.optionId == opt!.id) {
           final descriptiveQuestion =
           Question(
               title: opt.optionTextTamil,
               quesNum: quesNum,
               questionText:
               "${quesNum}.${j+1}.${opt!.subQuestions![j].questionTextTamil ?? ""}",
               type: QuestionType.descriptive,
               answerText: descriptiveTextField[index]?.text,
               questionId:opt!.subQuestions![j].id,
               mainQuestionId: questIdMain,
             sec: currentSectionIndex
           );


           // questions1[index + 1] = descriptiveQuestion;
           if (opt!.subQuestions!.length > 0) {
             int tempIndex = index + 1;
             questions1.insert(index + 1, descriptiveQuestion);
             questions1[tempIndex].answerText = null;
             selectedOption!["${sec}_${opt!.subQuestions![j].id}"] = null;
             //missedQuestions.insert(index + 1, descriptiveQuestion);
           }

         } else if (opt!.subQuestions![j].questionType ==
             "predefined_answers") {
           /*if ((*//*index+1 == quesNum && *//*count["${sec}_${questIdMain}"]! > 0) || opt!.subQuestions!.length < 1) {
             questions1.removeAt(index + 1);
           }*/
          // count["${sec}_${questIdMain}"] = count["${sec}_${questIdMain}"]! + 1;
           final preDefineQues =
           Question(
               quesNum: quesNum,
               questionText:
               "${quesNum}.${j+1}.${opt!.subQuestions![j].questionTextTamil ?? ""}",
               type: QuestionType.dropdown,
               optionsList: opt!.subQuestions![j].options,
               options: opt!.subQuestions![j].options!.map((
                   optname) => optname.optionTextTamil).toList(),
               answerText: descriptiveTextField[index]?.text,
               questionId: opt!.subQuestions![j].id,
               mainQuestionId: questIdMain,
             sec: currentSectionIndex
           );
           if (opt!.subQuestions!.length > 0) {
             int tempIndex = index + 1;
             questions1.insert(index + 1, preDefineQues);
             questions1[tempIndex].answerText = null;
             selectedOption!["${sec}_${opt!.subQuestions![j].id}"] = null;
             //missedQuestions.insert(index + 1, preDefineQues);
           }
         } else if (opt!.subQuestions![j].questionType ==
             "yes_no") {
           /*if (*//*index+1 == quesNum &&*//* count["${sec}_${questIdMain}"]! > 0) {
             questions1.removeAt(index + 1);
           }
           count["${sec}_${questIdMain}"] = count["${sec}_${questIdMain}"]! + 1;*/
           final yesNoQuest=
           Question(
               quesNum: quesNum,
               questionText:
               "${quesNum}.${j+1}.${opt!.subQuestions![j].questionTextTamil ?? ""}",
               type: QuestionType.yesNo,
               answerText: descriptiveTextField[index]?.text,
               mainQuestionId: questIdMain,
             sec: currentSectionIndex
           );
           int tempIndex = index + 1;
           questions1.insert(index + 1, yesNoQuest);
           questions1[tempIndex].answerText = null;
           //selectedOption!["${sec}_${opt!.subQuestions![j].id}"] = null;
           //missedQuestions.insert(index + 1, yesNoQuest);
         }
       }
     } else if (opt.subQuestions != null && opt!.subQuestions?.isEmpty) {
       /*count["${sec}_${questIdMain}"] = 0;
       questions1.removeAt(index + 1);*/
       /*for (int i =0 ; i < count[questIdMain]!; i++) {
         questions1.removeAt(index + 1);
       }
       count[questIdMain] = 0;*/
     }
  }

  onDropDownTap(List<Options> optionsList, dynamic val,int quesNum,int index,int? questIdMain,int sec, int? mainQuesId){
    if (optionsList!.length > 0 ) {
      for (int i = 0; i < optionsList!.length; i++) {
        if(optionsList[i].id == val.id) {
          checkNestedQuestions(optionsList![i],quesNum,index,questIdMain,sec,mainQuesId);
         /* if (optionsList![i].subQuestions!.isNotEmpty) {
            for (int j = 0; j < optionsList![i].subQuestions!.length; j++) {
              if (optionsList![i].subQuestions![j].questionType ==
                  "descriptive" && optionsList![i].subQuestions![j].pivot!.optionId == optionsList![i].id) {
                 if ((index+1 == quesNum && count > 0) || optionsList![i].subQuestions!.length < 1) {
                  questions1.removeAt(index + 1);
                }
                count++;
                final descriptiveQuestion =
                  Question(
                    title: optionsList[i].optionTextTamil,
                    quesNum: quesNum,
                    questionText:
                    "${quesNum}.${j+1}.${optionsList![i].subQuestions![j].questionTextTamil ?? ""}",
                    type: QuestionType.descriptive,
                    answerText: descriptiveTextField[index]?.text,
                    questionId:optionsList![i].subQuestions![j].id,
                    mainQuestionId: questIdMain
                  );


               // questions1[index + 1] = descriptiveQuestion;
                 if (optionsList![i].subQuestions!.length > 0) {
                   questions1.insert(index + 1, descriptiveQuestion);
                 }

              } else if (optionsList![i].subQuestions![j].questionType ==
                  "predefined_answers") {
                if ((index+1 == quesNum && count > 0) || optionsList![i].subQuestions!.length < 1) {
                  questions1.removeAt(index + 1);
                }
                count++;
                final preDefineQues =
                  Question(
                    quesNum: quesNum,
                    questionText:
                    "${quesNum}.${j+1}.${optionsList![i].subQuestions![j].questionTextTamil ?? ""}",
                    type: QuestionType.dropdown,
                    optionsList: optionsList![i].subQuestions![j].options,
                    options: optionsList![i].subQuestions![j].options!.map((
                        optname) => optname.optionTextTamil).toList(),
                    answerText: descriptiveTextField[index]?.text,
                      questionId: optionsList![i].subQuestions![j].id,
                      mainQuestionId: questIdMain
                  );
                if (optionsList![i].subQuestions!.length > 0)
                questions1.insert(index + 1 , preDefineQues);
              } else if (optionsList![i].subQuestions![j].questionType ==
                  "yes_no") {
                if (index+1 == quesNum && count > 0) {
                  questions1.removeAt(index + 1);
                }
                count++;
                final yesNoQuest=
                  Question(
                    quesNum: quesNum,
                    questionText:
                    "${quesNum}.${j+1}.${optionsList![i].subQuestions![j].questionTextTamil ?? ""}",
                    type: QuestionType.yesNo,
                    answerText: descriptiveTextField[index]?.text,
                      mainQuestionId: questIdMain
                  );
                    questions1.insert(index + 1, yesNoQuest);
              }
            }
          }*/
        } else {
          // getYesTapAction(index);
        }
      }
    }
  }

  Future<bool> checkFillorNot() async {
    for (int i = 0; i < questions1.length;i++) {
      if (currentSectionIndex.toString() == questions1[i].sec.toString()) {
        if (questions1[i].answerText == null || questions1[i].answerText!.toString().trim().isEmpty) {
          isFillAll = false;
          update();
          break;
        } else {
          isFillAll = true;
          update();
        }
      }
    }
    return isFillAll;
  }

  void handleSubmit(getQuestionResponseModel? startSurveyResponseModel) {
    final subSections = startSurveyResponseModel?.data?.sections;
    if (subSections != null && currentSectionIndex < subSections.length - 1) {

      currentSectionIndex++;
      nextButtonAndCheckBoxDisable();
      getQuestion(startSurveyResponseModel!);
      if(sections!.questions!.length > 0){
        answers = {};
        startTime = DateTime.now();
        count = {};
        fetQuestions(sections!,currentSectionIndex);
        scrollController.animateTo(
          0.0,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeOut,
        );
      }
      else{
        nextButtonAndCheckBoxEnable();
        submitQuestionApi();
        print("objectghghh");
      }
    } else {
      nextButtonAndCheckBoxEnable();
      submitQuestionApi();
    }
  }

  getYesTapAction(List<Options>? optionsList, int index,int quesNum,dynamic quesId, int pos,int sec, int mainQuesId){
  List<SubQuestionResponse>? subQuestions=  [];
  var ans = answers[index] == true ? "ஆம்" : "இல்லை";
  //count = 0;
  if(questions1[index].optionsList != null){
    questions1[index]!.optionsList?.forEach((opt){
      if(opt.optionTextTamil == ans) {
        subQuestions.add(SubQuestionResponse(questionId: opt.id!, answerText: answers[index] == true ? "ஆம்" : "இல்லை"));
        if (optionsList!.length > 0 ) {
          for (int i = 0; i < optionsList.length; i++) {
            if(i.toString() == pos.toString()) {
              checkNestedQuestions(optionsList[i],quesNum,index,quesId,sec,mainQuesId);
            }
          }
        }
        update();
      } else {
         int temp = count["${mainQuesId}_${quesId}"] != null ? count["${mainQuesId}_${quesId}"]! : 0;
        if(temp > 0 && ( isOptionSelectedAlready != null && isOptionSelectedAlready[quesId] == opt.optionTextTamil)) {
          for (int i =0 ; i< count["${mainQuesId}_${quesId}"]!; i++){
            int tempIndex = index + 1;
            questions1[tempIndex].answerText = null;
            questions1.removeAt(tempIndex);
           /* if (opt.subQuestions!.isNotEmpty) {
              for (int j = 0; j < opt.subQuestions!.length; j++) {
                int temp1 = count[opt.subQuestions![j].id] != null ? count[opt.subQuestions![j].id]! : 0;
                if ( temp1> 0) {
                  questions1.removeAt(index+1);
                }
              }
            }*/
          }
          count["${mainQuesId}_${quesId}"] = 0;
          List keysToRemove = count.keys.toList();
          dynamic tempKey;
          for (int i = 1; i < keysToRemove.length - 1; i++) {
            List<String> currentParts = keysToRemove[i].split('_');
            List<String> nextParts = keysToRemove[i + 1].split('_');

            String currentRight = currentParts[1]; // child of current
            String nextLeft = nextParts[0]; // parent of next
            if (int.parse(currentParts[0]) >=
                int.parse(mainQuesId.toString()) &&
                int.parse(currentParts[1]) >=
                    int.parse(quesId.toString())) {
              if (currentRight == nextLeft) {
                print(
                    "✅ Match: $currentRight == $nextLeft between '${keysToRemove[i]}' and '${keysToRemove[i +
                        1]}'");
                int temp = count[keysToRemove[i]] != null
                    ? count[keysToRemove[i]]!
                    : 0;
                if (temp > 0) {
                  questions1.removeAt(index + 1);
                  count[keysToRemove[i]] = 0;
                }
              } else {
                print(
                    "❌ Mismatch: $currentRight != $nextLeft between '${keysToRemove[i]}' and '${keysToRemove[i +
                        1]}'");
              }
            }
          }
        }
      }
    });
  }
   // submitQuestions.add((QuestionResponse(questionId: questions1[index].questionId ?? 0, answerText: questions1[index].questionText,subQuestions:subQuestions)));
}

  nextTap(Sections section, List<Question> questions) {
    // 🔹 Step 1: Build a map of all subquestions by their parentId
    Map<String, List<Question>> subQuestionMap = {};

    for (var question in questions) {
      // Subquestion if mainQuestionId != questionId
      if (question.mainQuestionId != null && question.mainQuestionId != question.questionId) {
        int? parentId = question.mainQuestionId!;
        subQuestionMap[parentId!.toString()] = subQuestionMap[parentId.toString()] ?? [];
        subQuestionMap[parentId.toString()]!.add(question);
      }
    }

    // 🔹 Step 2: Recursive builder using your rule
    List<SubQuestionResponse> buildSubQuestions(String parentId) {
      if (!subQuestionMap.containsKey(parentId)) return [];

      return subQuestionMap[parentId]!.map((q) {
        return SubQuestionResponse(
          questionId: q.questionId!,
          answerText: q.answerText ?? "",
          subQuestions: buildSubQuestions(q.questionId!.toString()), // recursive
        );
      }).toList();
    }

    // 🔹 Step 3: Build main question responses only for main questions
    List<QuestionResponse> submitQuestions = [];

    for (var q in questions) {
      // Main question if mainQuestionId == questionId
      if (q.mainQuestionId == q.questionId) {
        submitQuestions.add(
          QuestionResponse(
            questionId: q.questionId!,
            answerText: q.answerText ?? "",
            subQuestions: buildSubQuestions(q.questionId!.toString()),
          ),
        );
      }
    }

    // 🔹 Step 4: Save the section response
    responseMap["${section.sectionId}"] = SectionResponse(
      startTime: formatDateToNoon(startTime.toString()),
      endTime: formatDateToNoon(DateTime.now().toString()),
      questions: submitQuestions,
    );
  }



  submitQuestionApi(){

    final request = SubmitSurveyRequest(
      surveyResponseId: surveyResponseId,
      latitude: lat,
      longitude: long,
      responses: responseMap,
    );

    NetworkProvider().submitResponse(
        requestBody: request,
        onSuccess: (data){
          if (data != null) {
            print("All sections completed");
            surveyResponseId = null;
            Get.toNamed(RouteName.LOCATION_OFF_SCREEN);
          } else {
           Get.offAllNamed(RouteName.START_SURVEY);
          }

        },
        onError: (error){
            showErrorAlert("அச்சச்சோ!", "நீங்கள் சில கேள்விகளுக்கு பதிலளிக்கத் தவறிவிட்டீர்கள்.", "சரி");
        });
  }

  showErrorAlert (title, error, firstButtonText) {
    CustomAlert(Get.context!,
        titleText: TitleText(
            name: title,
            semantics: title,
            key: 'general_error_title_text'),
        contentText: ContentText(
            name:
            error,
            semantics: error,
            key: 'general_error_description_text'),
        okButton: OKButton(
            name:
            firstButtonText,
            action: () async {
              Get.offNamedUntil(
                  RouteName.DASHBOARD_ROUTE, (route) => false);
            },
            semantics:
            firstButtonText,
            key: 'general_error_ok_button'),
        valKey: '');
  }

  showSectionErrorAlert (title, error, firstButtonText) {
    CustomAlert(Get.context!,
        titleText: TitleText(
            name: title,
            semantics: title,
            key: 'general_error_title_text'),
        contentText: ContentText(
            name:
            error,
            semantics: error,
            key: 'general_error_description_text'),
        okButton: OKButton(
            name:
            firstButtonText,
            action: () async {
              Get.back();
            },
            semantics:
            firstButtonText,
            key: 'general_error_ok_button'),
        valKey: '');
  }

  /*submitQuestionApiCall() {
    final sections = startSurveyResponseModel.data?.sections ?? [];

    for (var section in sections) {
      final List<QuestionResponse> questionResponses = [];

      for (var question in section.questions ?? []) {
        final answer = answers[question.id];

        if (answer != null) {
          List<SubQuestionResponse> subResponses = [];

          for (var opt in question.options ?? []) {
            for (var subQ in opt.subQuestions ?? []) {
              final subAnswer = answers[subQ.id];
              if (subAnswer != null) {
                subResponses.add(SubQuestionResponse(
                  questionId: subQ.id!,
                  answerText: subAnswer.toString(), // convert true/false to "ஆம்"/"இல்லை" if needed
                ));
              }
            }
          }

          questionResponses.add(QuestionResponse(
            questionId: question.id!,
            answerText: answer.toString(), // convert to string or custom Tamil logic
            subQuestions: subResponses,
          ));
        }
      }

      responseMap["${section.sectionId!}"] = SectionResponse(
        startTime:  "", // capture these on section start
        endTime: "",     // capture on section end
        questions: questionResponses,
      );
    }

    final request = SubmitSurveyRequest(
      surveyResponseId: 1,
      latitude: "...",
      longitude: "...",
      responses: responseMap,
    );

    NetworkProvider().submitResponse(
      requestBody: request,
      onSuccess: (data) {
        if (data != null) {
          print("Submitted successfully");
          Get.toNamed(RouteName.LOCATION_OFF_SCREEN);
        }
      },
      onError: (error) {
        print("Submission error: $error");
      },
    );
  }*/


  nextButtonAndCheckBoxDisable(){
   isNextButtonTap = false;
   confirmChecked = false;
   update();
 }
 nextButtonAndCheckBoxEnable(){
   isNextButtonTap = true;
   confirmChecked = true;
   update();
 }

 /// lat long
  Future<void> getLatLong() async {
    if (await checkLocationAccess()){
      var locationData = await location.getLocation();
      lat = "${locationData.latitude}";
      long = "${locationData.longitude}";
      print("Latitude: ${lat}");
      print("Longitude: ${lat}");
      update();
    }else {
      //showLocationAlert("","Please enable location services and grant location permission to continue.","ok");
    }
  }
}

class Question {
  final String? title;
  final int? questionId;
  final int? mainQuestionId;
  final int quesNum;
  final String questionText;
  final QuestionType type;
  final List<dynamic>? options;
  final List<Options>? optionsList;
  late String? answerText;
  int? sec;

  Question({
     this.title,
     this.questionId,
    this.mainQuestionId,
    required this.quesNum,
    required this.questionText,
    required this.type,
    this.options,
    this.optionsList,
    this.answerText,
    this.sec,
  });
}

enum QuestionType {
  yesNo,
  dropdown,
  predefinedAnswers,
  descriptive
}




