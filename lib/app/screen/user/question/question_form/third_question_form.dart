import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widget/dropdown/label_with_dropdown.dart';

class ThirdQuestionForm extends StatefulWidget {
  final String question;
  final Map<String, dynamic> trainingTimeValue;
  const ThirdQuestionForm({
    super.key,
    required this.question,
    required this.trainingTimeValue,
  });

  @override
  State<ThirdQuestionForm> createState() => _ThirdQuestionFormState();
}

class _ThirdQuestionFormState extends State<ThirdQuestionForm> {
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
        ListView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            LabelWithDropdown(
              dropdownList: List.generate(widget.trainingTimeValue.length,
                  (index) => widget.trainingTimeValue.values.elementAt(index)),
              labelText: "Lundi",
              onCallback: (value) {},
            ),
            LabelWithDropdown(
              dropdownList: List.generate(widget.trainingTimeValue.length,
                  (index) => widget.trainingTimeValue.values.elementAt(index)),
              labelText: "Mardi",
              onCallback: (value) {},
            ),
            LabelWithDropdown(
              dropdownList: List.generate(widget.trainingTimeValue.length,
                  (index) => widget.trainingTimeValue.values.elementAt(index)),
              labelText: "Mercredi",
              onCallback: (value) {},
            ),
            LabelWithDropdown(
              dropdownList: List.generate(widget.trainingTimeValue.length,
                  (index) => widget.trainingTimeValue.values.elementAt(index)),
              labelText: "Jeudi",
              onCallback: (value) {},
            ),
            LabelWithDropdown(
              dropdownList: List.generate(widget.trainingTimeValue.length,
                  (index) => widget.trainingTimeValue.values.elementAt(index)),
              labelText: "Vendredi",
              onCallback: (value) {},
            ),
            LabelWithDropdown(
              dropdownList: List.generate(widget.trainingTimeValue.length,
                  (index) => widget.trainingTimeValue.values.elementAt(index)),
              labelText: "Dimanche",
              onCallback: (value) {},
            ),
            LabelWithDropdown(
              dropdownList: List.generate(widget.trainingTimeValue.length,
                  (index) => widget.trainingTimeValue.values.elementAt(index)),
              labelText: "Lundi",
              onCallback: (value) {},
            ),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
