import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widget/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widget/dropdown/tag_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widget/tag/selection_tag.dart';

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
      insetPadding: const EdgeInsets.all(24),
      backgroundColor: Colors.white,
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
              Text(
                "Quel est l'objectif de score ou niveau que vous aimeriez atteindre ?",
                style: textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GridView.builder(
                itemCount: 7,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 20,
                  mainAxisExtent: 55,
                ),
                itemBuilder: (context, index) {
                  return const SelectionTag(text: "-de 72");
                },
              ),
              const SizedBox(
                height: 20,
              ),
              const Divider(
                color: AppColors.grey,
              ),
              const SizedBox(
                height: 20,
              ),
              const TagWithDropdown(
                dropdownList: const [
                  "1 HPC",
                  "2 HPC",
                  "3 HPC",
                  "4 HPC",
                  "5 HPC"
                ],
                tagText: "Mobilité",
                preffixText: "/10",
              ),
              const SizedBox(
                height: 20,
              ),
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
            backgroundColor: AppColors.grey40,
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
