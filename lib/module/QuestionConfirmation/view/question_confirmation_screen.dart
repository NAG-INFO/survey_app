
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:survey_app/assets/asset_config.dart';

import '../../../apiservice/models/start_survey_error_model.dart';
import '../../../navigations/route_navigation.dart';
import '../../../utils/globals.dart';
import '../controller/questions_confirmation_controller.dart';


class QuestionInformationScreen extends GetView<QuestionConfirmationController> {
  QuestionInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<QuestionConfirmationController>(builder: (controller){
      return Scaffold(
        appBar: AppBar(
          title:  Text(answerQuestionsPrompt.tr,
            style: TextStyle(
              fontWeight: FontWeight.bold,
                fontSize: 14),
            maxLines: 2,),
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 15, top: 15,),
              child: GestureDetector(
                child:  Image.asset(
                  CLOSE_ICON,
                  color: Colors.black,
                  scale: 1.5,
                ),
                onTap: () {
                  Get.toNamed(RouteName.SEARCH_SURVEY);
                  // Close action
                  // Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
        body:/* PageView(
          controller: controller.pageController,
          onPageChanged: null,
          children: SectionWidget(),
        ),*/ Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView.builder(
            itemCount: controller.questions1.length,
            controller: controller.scrollController,
            itemBuilder: (context, index) {
              final question = controller.questions1[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: buildQuestionWidget(index, question, controller.currentSectionIndex),
              );
            },
          ),
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            controller.isNextButtonTap ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: bottomActionWidgets(context,controller),
            ) : Container(),
            !controller.isNextButtonTap ? SizedBox(
              height: 50,
              width: double.infinity,
              child: GestureDetector(
                onTap: () async {
                  if (await controller.checkFillorNot()) {
                    controller.isNextButtonTap = true;
                    controller.nextTap(
                        controller.sections!, controller.questions1);
                    controller.update();
                    debugPrint('Answers: ${controller.answers}');
                  } else {
                    controller.showSectionErrorAlert("அச்சச்சோ!", "இந்தப் பகுதியில் சில கேள்விகளுக்கு நீங்கள் பதிலளிக்கத் தவறிவிட்டீர்கள்.", "சரி");
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  color: Colors.blue,
                  child: Text(
                    nextButtonTitle.tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ) : Container(),
          ],
        ),
      );
    });

  }

  Widget buildQuestionWidget(int index, Question question,int sec) {
    switch (question.type) {
      case QuestionType.yesNo:
        return buildYesNoQuestion(
            question.quesNum,
            index,
            question,
            question.optionsList!.toList(),
            question.questionText,
             question.questionId,
            question.mainQuestionId,
          sec
          );
      case QuestionType.predefinedAnswers:
      //  return buildYesNoQuestion(index, question.questionText,question);
      case QuestionType.dropdown:
        return buildDropdownQuestion(
          question.quesNum,
          index,
          question.questionText,
          question.options!,
          question.optionsList!.toList(),
          question.questionId,
            question.mainQuestionId,
            sec
        );
      case QuestionType.descriptive:
        return buildDescriptive(
          index,
          question.questionText,
            question.questionId,
          question.mainQuestionId
        );

    }
  }

  Widget buildYesNoQuestion(int quesNum,int index, Question ques, List<Options>? optionsList, String questionText,int? questId,int? mainQuestId, int? sec) {
    bool? selectedAnswer = controller.answers[index] as bool?;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          questionText,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: (){
                  if(!controller.isNextButtonTap && (controller.answers[index] == null ||controller.answers[index] == false)){
                    controller.answers[index] = true;
                    controller.questions1[index].answerText = controller.answers[index] == true ? ques.optionsList![0].id.toString() :  ques.optionsList![1].id.toString();
                    controller.update();
                    controller.getYesTapAction(optionsList!, index,quesNum,questId,0,sec!,mainQuestId!);
                    controller.update();
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selectedAnswer == true
                        ? Colors.green.withOpacity(0.7)
                        : Colors.green.withOpacity(0.075),
                    border: Border.all(
                      color: selectedAnswer == true ? Colors.green.withOpacity(0.7): Colors.green.withOpacity(0.7), // or any other color you want
                      width: selectedAnswer == true ? 1.0 : 0.5,          // specify the width of the border
                    ),
                    borderRadius: BorderRadius.circular(4), // optional: to round corners
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 12),
                  child: Text(yesButtonTitle.tr,style: TextStyle(fontSize: 14),),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: GestureDetector(
                onTap: (){
                  if(!controller.isNextButtonTap && (controller.answers[index] == null || controller.answers[index] == true)){
                    controller.answers[index] = false;
                    controller.questions1[index].answerText = controller.answers[index] == true ? ques.optionsList![0].id.toString() :  ques.optionsList![1].id.toString();
                    controller.getYesTapAction(optionsList!, index,quesNum,questId,1,sec!,mainQuestId!);
                    controller.update();
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selectedAnswer == false
                        ? Colors.red.withOpacity(0.7)
                        : Colors.red.withOpacity(0.075),
                    border: Border.all(
                      color: selectedAnswer == false ? Colors.red.withOpacity(0.7) :Colors.red.withOpacity(0.7), // or any other color you want
                      width: selectedAnswer == false ? 1.0 :0.5,          // specify the width of the border
                    ),
                    borderRadius: BorderRadius.circular(4), // optional: to round corners
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 12),
                  child: Text(noButtonTitle.tr,style: TextStyle(fontSize: 14),),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildDropdownQuestion(
      int quesNum,int index, String questionText, List<dynamic> options,List<Options>? optionsList,int? questId,int? mainQuestId, int? sec) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          questionText,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: DropdownButtonFormField<Options>(
            isExpanded: true,
            key: Key('dropdown-${questId}'),
            value: controller.selectedOption!["${sec}_${questId}"] ?? null,
            onChanged: !controller.isNextButtonTap ? (Options? value) {
              if (controller.answers[index] == null || controller.answers[index] != value!.id.toString()) {
                if (!controller.isNextButtonTap) {
                  controller.answers[index] = value!.id.toString();
                  controller.questions1[index].answerText = value.id.toString();
                  controller.onDropDownTap(
                      optionsList!,
                      value,
                      quesNum,
                      index,
                      questId,
                      sec!,
                      mainQuestId);
                  //selectedOption = value;
                  controller.selectedOption!["${sec}_${questId}"] = value;
                  controller.update();
                }
              }
            } : null,
            validator: (value) =>
            value == null ? 'விருப்பதsds்தை தேர்வு செய்யவும' : null,
            selectedItemBuilder: (BuildContext context) {
              return optionsList!.map<Widget>((Options option) {
                return Text(
                  option.optionTextTamil!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                );
              }).toList();
            },
            items: optionsList!.map((Options option) {
              return DropdownMenuItem<Options>(
                key: Key('option-${option.id}'),
                value: option,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(option.optionTextTamil!),
                ),
              );
            }).toList(),
            decoration: InputDecoration(
              filled: true,
              fillColor: Color(controller.selectedOption!["${sec}_${questId}"]!= null ? 0xFF668aff: 0xFFE0E7FF),
              border: OutlineInputBorder(),
              hintText: "விருப்பத்தை தேர்வு செய்யவும்"
            ),
          ),
        ),
      ],
    );
  }

  Widget buildDescriptive(int index, String questionText,int? questId, int? mainQuesId) {
    final textController = controller.descriptiveTextField[index] ??
        (controller.descriptiveTextField[index] = TextEditingController());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          questionText,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        TextFormField(

          enabled: !controller.isNextButtonTap,
          keyboardType: TextInputType.text,
          controller: textController,
          decoration: const InputDecoration(
            hintText: 'பதில்',
          ),
          onChanged: (value) {
            controller.questions1[index].answerText = value;
          },
        ),
      ],
    );
  }


  Widget bottomActionWidgets(BuildContext context,QuestionConfirmationController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      confirmCheckboxWidget(controller),
      const SizedBox(height: 5),
      proceedButtonWidget(controller),
      const SizedBox(height: 8),
      editButtonWidget(controller),
    ],
  );
}


Widget confirmCheckboxWidget(QuestionConfirmationController controller) {
  return CheckboxListTile(
    controlAffinity: ListTileControlAffinity.leading,
    title: const Text("அடுத்ததாக செல்லும் முன், உங்கள் பதிலை சரிபார்க்கவும்.",
      textAlign: TextAlign.left,
      style: TextStyle(
          fontWeight: FontWeight.bold,fontSize: 14 )
      ,maxLines: 2,),
    value: controller.confirmChecked,
    onChanged: (value) {
        controller.confirmChecked = value!;
        controller.update();
    },
  );
}

Widget proceedButtonWidget(QuestionConfirmationController controller) {
  return GestureDetector(
    onTap: (){
     if (controller.confirmChecked)
     {
       controller.handleSubmit(controller.startSurveyResponseModel);
     }else {

      }
    },
    child: Container(
      height: 60,
      alignment: Alignment.center,
      color: controller.confirmChecked ? Colors.blue : Colors.grey,
      child: const Text(
        "சரிபார்க்கப்பட்டது, அடுத்ததை தொடரவும்",
        textAlign: TextAlign.center,
        style: TextStyle(
        color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
      ),
      ),
    ),
  );
}

Widget editButtonWidget(QuestionConfirmationController controller) {
  return GestureDetector(
    onTap: (){
      controller.isNextButtonTap = false;
      //controller.answers = {};
      controller.update();
    },
    child: Container(
        height: 40,
        alignment: Alignment.center,
        color: Colors.grey,
        child: const Text(
          "மீண்டும் திருத்து",
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),
  );
}

List<Widget> SectionWidget() {
    List<Widget> sectionWidgets = <Widget>[];
    for (int i =0; i < controller.startSurveyResponseModel.data!.sections!.length; i++) {
      sectionWidgets.add(Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: controller.questions1.length,
          itemBuilder: (context, index) {
            final question = controller.questions1[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: buildQuestionWidget(index, question, i),
            );
          },
        ),
      ));
    }
    return sectionWidgets;
}
}