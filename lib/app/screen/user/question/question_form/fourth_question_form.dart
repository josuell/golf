import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:provider/provider.dart';

class FourthQuestionForm extends StatefulWidget {
  final String question;
  final Map<String, dynamic> gameSectorImprovement;
  final Map<String, dynamic> gameSectorImprovementValue;
  const FourthQuestionForm({
    super.key,
    required this.question,
    required this.gameSectorImprovement,
    required this.gameSectorImprovementValue,
  });

  @override
  State<FourthQuestionForm> createState() => _FourthQuestionFormState();
}

class _FourthQuestionFormState extends State<FourthQuestionForm> {
  Map<String, int> selectionIndexes = {};

  void initGameSelector() {
    for (var i = 0; i < widget.gameSectorImprovement.length; i++) {
      selectionIndexes.addAll({(i + 1).toString(): 1});
    }
  }

  @override
  void initState() {
    super.initState();
    initGameSelector();
  }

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
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: selectionIndexes.length,
            itemBuilder: (context, sectorIndex) {
              int index =
                  int.parse(selectionIndexes.keys.elementAt(sectorIndex));
              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                child: LabelWithDropdown(
                  dropdownList: List.generate(
                      widget.gameSectorImprovementValue.length,
                      (valueIndex) => widget.gameSectorImprovementValue.values
                          .elementAt(valueIndex)),
                  labelText: widget.gameSectorImprovement.values
                      .elementAt(sectorIndex),
                  selectedValue: userProvider.gameSectorResponse.isNotEmpty
                      ? widget.gameSectorImprovementValue[
                          (userProvider.gameSectorResponse[index.toString()])
                              .toString()]
                      : null,
                  onChange: (dropIndex, value) {
                    setState(() {
                      if (userProvider.gameSectorResponse.isNotEmpty) {
                        selectionIndexes.clear();
                        selectionIndexes
                            .addAll(userProvider.gameSectorResponse);
                      }
                      selectionIndexes[index.toString()] = (dropIndex + 1);
                    });
                    userProvider.setGameSectorResponse(selectionIndexes);
                  },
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
