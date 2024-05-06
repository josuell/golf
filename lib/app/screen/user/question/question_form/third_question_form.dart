import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

class ThirdQuestionForm extends StatefulWidget {
  final String question;
  final Map<String, dynamic> trainingTimeValue;
  final Map<String, dynamic> trainingDay;
  final List<String> trainingTimeResponse;
  const ThirdQuestionForm({
    super.key,
    required this.question,
    required this.trainingTimeValue,
    required this.trainingDay,
    required this.trainingTimeResponse,
  });

  @override
  State<ThirdQuestionForm> createState() => _ThirdQuestionFormState();
}

class _ThirdQuestionFormState extends State<ThirdQuestionForm> {
  Map<String, int> selectionIndexes = {};
  Map<String, int> selectionHomeIndex = {};

  @override
  void initState() {
    super.initState();
    initDaySelected();
  }

  void initDaySelected() {
    QuestionProvider userProvider =
        Provider.of<QuestionProvider>(context, listen: false);
    for (var element in widget.trainingTimeResponse) {
      selectionIndexes.addAll({
        element: 1,
      });
    }
    for (var element in widget.trainingTimeResponse) {
      selectionHomeIndex.addAll({
        element: 1,
      });
    }
    userProvider.setTrainingTimeResponse(selectionIndexes);
    userProvider.setTrainingTimeHomeResponse(selectionHomeIndex);
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<QuestionProvider>(builder: (context, userProvider, _) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
          Text(
            word.atGolf,
            style: textTheme.displayMedium!.copyWith(
              color: ColorsPallete.green50,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          ListView.builder(
            shrinkWrap: true,
            itemCount: selectionIndexes.length,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, trainingIndex) {
              int index =
                  int.parse(selectionIndexes.keys.elementAt(trainingIndex));
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: LabelWithDropdown(
                  dropdownList: List.generate(
                      widget.trainingTimeValue.length,
                      (valueTimeIndex) => widget.trainingTimeValue.values
                          .elementAt(valueTimeIndex)),
                  labelText: widget.trainingDay.values.elementAt(index),
                  selectedValue: userProvider.trainingTimeResponse.isNotEmpty
                      ? widget.trainingTimeValue[
                          (userProvider.trainingTimeResponse[index.toString()])
                              .toString()]
                      : null,
                  onChange: (dropIndex, value) {
                    setState(() {
                      if (userProvider.trainingTimeResponse.isNotEmpty) {
                        selectionIndexes.clear();
                        selectionIndexes
                            .addAll(userProvider.trainingTimeResponse);
                      }
                      selectionIndexes[index.toString()] = (dropIndex + 1);
                    });
                    userProvider.setTrainingTimeResponse(selectionIndexes);
                  },
                ),
              );
            },
          ),
          const SizedBox(
            height: 20,
          ),
          Text(
            word.inHouse,
            style: textTheme.displayMedium!.copyWith(
              color: ColorsPallete.green50,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          LabelWithDropdown(
            dropdownList: List.generate(widget.trainingTimeValue.length,
                (index) => widget.trainingTimeValue.values.elementAt(index)),
            selectedValue: userProvider.trainingTimeHomeResponse["8"] != null
                ? widget.trainingTimeValue.values
                    .elementAt(userProvider.trainingTimeHomeResponse["8"]!)
                : null,
            onChange: (dropIndex, value) {
              setState(() {
                if (selectionHomeIndex.containsKey("8")) {
                  selectionHomeIndex["8"] == (dropIndex);
                } else {
                  selectionHomeIndex.addAll({
                    "8": (dropIndex),
                  });
                }
              });
              userProvider.setTrainingTimeHomeResponse(selectionHomeIndex);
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
