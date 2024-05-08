import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/widgets/tag/selection_tag.dart';
import 'package:provider/provider.dart';

class SecondQuestionForm extends StatefulWidget {
  final String question;
  final Map<String, dynamic> trainingDayTime;
  const SecondQuestionForm({
    super.key,
    required this.question,
    required this.trainingDayTime,
  });

  @override
  State<SecondQuestionForm> createState() => _SecondQuestionFormState();
}

class _SecondQuestionFormState extends State<SecondQuestionForm> {
  bool isValidate = false;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<QuestionProvider>(builder: (context, userProvider, _) {
      return Column(
        children: [
          Text(
            widget.question,
            textAlign: TextAlign.center,
            style: textTheme.displayMedium!.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          ListView.builder(
            itemCount: widget.trainingDayTime.length - 1,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                child: SelectionTag(
                  isSelected: userProvider.trainingDayResponse
                      .contains(widget.trainingDayTime.keys.elementAt(index)),
                  onTap: () {
                    userProvider.setTrainingDayResponse((index + 1).toString());
                  },
                  text: widget.trainingDayTime.values.elementAt(index),
                ),
              );
            },
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      );
    });
  }
}
