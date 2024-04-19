import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/widget/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widget/tag/selection_tag.dart';

class FirstQuestionForm extends StatefulWidget {
  final String question;
  final String questionLabel;
  final Map<String, dynamic> objectives;
  final List<double> hcp;
  const FirstQuestionForm({
    super.key,
    required this.question,
    required this.objectives,
    required this.hcp,
    required this.questionLabel,
  });

  @override
  State<FirstQuestionForm> createState() => _FirstQuestionFormState();
}

class _FirstQuestionFormState extends State<FirstQuestionForm> {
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
        GridView.builder(
          itemCount: widget.objectives.length.isOdd
              ? widget.objectives.length - 1
              : widget.objectives.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 20,
            mainAxisExtent: 55,
          ),
          itemBuilder: (context, index) {
            return SelectionTag(
              isSelected: selectionIndex == index,
              onTap: () {
                setState(() {
                  selectionIndex = index;
                });
              },
              text: widget.objectives.values.elementAt(index),
            );
          },
        ),
        const SizedBox(
          height: 20,
        ),
        Visibility(
          visible: widget.objectives.length.isOdd,
          child: SelectionTag(
            isSelected: selectionIndex == widget.objectives.length,
            onTap: () {
              setState(() {
                selectionIndex = widget.objectives.length;
              });
            },
            text: widget.objectives.values.last,
          ),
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
        LabelWithDropdown(
          dropdownList: List.generate(
              widget.hcp.length, (index) => "${widget.hcp[index]} HPC"),
          labelText: widget.questionLabel,
          onCallback: (value) {},
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
