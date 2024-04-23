import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/features/user/provider/user_provider.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widgets/tag/selection_tag.dart';
import 'package:provider/provider.dart';

class FirstQuestionForm extends StatefulWidget {
  final String question;
  final Map<String, dynamic> objectives;
  final List<double> hcp;
  const FirstQuestionForm({
    super.key,
    required this.question,
    required this.objectives,
    required this.hcp,
  });

  @override
  State<FirstQuestionForm> createState() => _FirstQuestionFormState();
}

class _FirstQuestionFormState extends State<FirstQuestionForm> {
  int? selectionIndex;
  bool isValidate = false;
  Map<String, dynamic>? data = {};
  double hcp = 0;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<UserProvider>(builder: (context, userProvider, _) {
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
                isSelected: userProvider.objectifResponse == (index + 1),
                onTap: () {
                  userProvider.setObjectifResponse(index + 1);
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
              isSelected:
                  userProvider.objectifResponse == widget.objectives.length,
              onTap: () {
                userProvider.setObjectifResponse(widget.objectives.length);
              },
              text: widget.objectives.values.last,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          const Divider(
            color: ColorsPallete.grey,
          ),
          const SizedBox(
            height: 20,
          ),
          LabelWithDropdown(
            dropdownList: List.generate(
                widget.hcp.length, (index) => "${widget.hcp[index]} HPC"),
            labelText: "Index",
            selectedValue: userProvider.objectifResponse != -1
                ? userProvider.hcpResponse.toString()
                : null,
            onChange: (dropIndex, value) {
              userProvider.setHcpResponse(widget.hcp[dropIndex - 1]);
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
