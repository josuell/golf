import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widget/tag/selection_tag.dart';

class SecondQuestionForm extends StatefulWidget {
  final String question;
  final Map<String, dynamic> trainingTime;
  const SecondQuestionForm({
    super.key,
    required this.question,
    required this.trainingTime,
  });

  @override
  State<SecondQuestionForm> createState() => _SecondQuestionFormState();
}

class _SecondQuestionFormState extends State<SecondQuestionForm> {
  int? selectionIndex;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(
          widget.question,
          style: textTheme.displayMedium!.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        ListView.builder(
          itemCount: widget.trainingTime.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return SelectionTag(
              isSelected: selectionIndex == index,
              onTap: () {
                setState(() {
                  selectionIndex = index;
                });
              },
              text: widget.trainingTime.values.elementAt(index),
            );
          },
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
