import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/models/question/question_model.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_form/first_question_form.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/button/custom_text_button.dart';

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
  List<String> questionList = ["Question 1", "Question 2", "Question 3"];
  int questionIndex = 1;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return AlertDialog(
      insetPadding: const EdgeInsets.all(24),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Center(
        child: Text(
          word.questionWithParams(questionIndex),
          textAlign: TextAlign.center,
          style: textTheme.titleMedium,
        ),
      ),
      content: SizedBox(
        height: double.maxFinite,
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: FirstQuestionForm(
            question:
                "Quel est l'objectif de score ou niveau que vous aimeriez atteindre ?",
            objectives: widget.questionModel.objectives!,
            questionLabel: 'Quel est votre index ?',
            hcp: widget.questionModel.hcp!,
          ),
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
                if (questionIndex < ConstantValue.questionNumber) {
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
            backgroundColor: AppColors.grey40,
            onPressed: () {
              setState(() {
                if (questionIndex > 1) {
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
                decorationColor: AppColors.grey60,
                color: AppColors.grey60,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
