import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';

class FirstQuestionDialog extends StatefulWidget {
  final String firstQuestion;
  final List<String> firstChoices;
  final String secondeQuestion;
  final List<String> secondeChoices;
  const FirstQuestionDialog({
    super.key,
    required this.firstQuestion,
    required this.firstChoices,
    required this.secondeQuestion,
    required this.secondeChoices,
  });

  @override
  State<FirstQuestionDialog> createState() => _FirstQuestionDialogState();
}

class _FirstQuestionDialogState extends State<FirstQuestionDialog> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 192,
          width: 328,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: AppColors.darkBlue,
          ),
        ),
        const SizedBox(
          height: 16,
        ),
        Text(
          widget.firstQuestion,
          textAlign: TextAlign.center,
          style: textTheme.displayMedium!.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
