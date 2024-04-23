import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/user/provider/user_provider.dart';
import 'package:inside_golf_mobile/app/models/question/question_model.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_form/fifth_question_form.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_form/first_question_form.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_form/fourth_question_form.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_form/second_question_form.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_form/third_question_form.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:provider/provider.dart';

class QuestionScreen extends StatefulWidget {
  final QuestionModel questionModel;
  const QuestionScreen({
    super.key,
    required this.questionModel,
  });

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int questionIndex = 0;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<UserProvider>(builder: (context, userProvider, _) {
      return AlertDialog(
        insetPadding: const EdgeInsets.all(24),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Center(
          child: Text(
            word.questionWithParams(questionIndex + 1),
            textAlign: TextAlign.center,
            style: textTheme.titleMedium,
          ),
        ),
        content: SizedBox(
          height: double.maxFinite,
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: currentQuestion(userProvider, widget.questionModel),
          ),
        ),
        actions: [
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: CustomTextButton(
              text: questionIndex < ConstantValue.questionNumber
                  ? word.next
                  : word.send,
              onPressed: () {
                setState(() {
                  if (questionIndex < (ConstantValue.questionNumber - 1)) {
                    questionIndex++;
                  } else {
                    Navigator.of(context).pop();
                  }
                });
              },
            ),
          ),
          const SizedBox(
            height: 25,
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: CustomTextButton(
              text: word.previous,
              backgroundColor: ColorsPallete.grey40,
              onPressed: () {
                setState(() {
                  if (questionIndex > 0) {
                    questionIndex--;
                  }
                });
              },
            ),
          ),
          const SizedBox(
            height: 25,
          ),
          Center(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  if (questionIndex < ConstantValue.questionNumber) {
                    questionIndex++;
                  } else {
                    Navigator.of(context).pop();
                  }
                });
              },
              child: Text(
                word.forgotPassword,
                style: textTheme.displayLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                  decorationColor: ColorsPallete.grey60,
                  color: ColorsPallete.grey60,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget currentQuestion(
      UserProvider userProvider, QuestionModel questionModel) {
    List<Widget> questionListScreen = [
      FirstQuestionForm(
        question: questionModel.questionParameters!.section1!.sectionQuestion!,
        objectives: questionModel.objectives!,
        hcp: questionModel.hcp!,
      ),
      SecondQuestionForm(
        question: questionModel.questionParameters!.section2!.sectionQuestion!,
        trainingDayTime: questionModel.trainingDay!,
      ),
      ThirdQuestionForm(
        question: questionModel.questionParameters!.section3!.sectionQuestion!,
        trainingTimeValue: questionModel.trainingTimeValue!,
        trainingDay: questionModel.trainingDay!,
        trainingTimeResponse: userProvider.trainingDayResponse,
      ),
      FourthQuestionForm(
          question:
              questionModel.questionParameters!.section4!.sectionQuestion!,
          gameSectorImprovement: questionModel.gameSectorImprovement!,
          gameSectorImprovementValue:
              questionModel.gameSectorImprovementValue!),
      FifthQuestionForm(
          question:
              questionModel.questionParameters!.section5!.sectionQuestion!,
          improvementTechnic: questionModel.improvementTechnic!,
          improvementPhysic: questionModel.improvementPhysic!,
          improvementPhysicValue: questionModel.improvementPhysicValue!,
          improvementTactic: questionModel.improvementTactic!,
          improvementMental: questionModel.improvementMental!)
    ];

    return questionListScreen[questionIndex];
  }
}
