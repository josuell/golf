import 'package:flutter/material.dart';
import 'package:flutter_statusbarcolor_ns/flutter_statusbarcolor_ns.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/button/custom_text_button.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  List<String> questionList = ["Question 1", "Question 2", "Question 3"];
  int questionIndex = 0;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return AlertDialog(
      insetPadding: EdgeInsets.all(24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: Center(
        child: Text(
          questionList[questionIndex],
          textAlign: TextAlign.center,
          style: textTheme.titleMedium,
        ),
      ),
      content: SizedBox(
        height: double.maxFinite,
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
              Text("Bonjour"),
            ],
          ),
        ),
      ),
      actions: [
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: CustomTextButton(
            text: questionIndex < (questionList.length - 1)
                ? "Suivant"
                : "Envoyer",
            onPressed: () {
              setState(() {
                if (questionIndex < (questionList.length - 1)) {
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
            text: "Précèdent",
            backgroundColor: AppColors.greyButton,
            onPressed: () {
              setState(() {
                questionIndex--;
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
                if (questionIndex < (questionList.length - 1)) {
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
                decorationColor: AppColors.greyTextButton,
                color: AppColors.greyTextButton,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
