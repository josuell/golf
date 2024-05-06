import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/tag_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widgets/tag/selection_tag.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

class FifthQuestionForm extends StatefulWidget {
  final String question;
  final Map<String, dynamic> improvementTechnic;
  final Map<String, dynamic> improvementPhysic;
  final List<int> improvementPhysicValue;
  final Map<String, dynamic> improvementTactic;
  final Map<String, dynamic> improvementMental;

  const FifthQuestionForm({
    super.key,
    required this.question,
    required this.improvementTechnic,
    required this.improvementPhysic,
    required this.improvementPhysicValue,
    required this.improvementTactic,
    required this.improvementMental,
  });

  @override
  State<FifthQuestionForm> createState() => _FifthQuestionFormState();
}

class _FifthQuestionFormState extends State<FifthQuestionForm> {
  Map<String, int> selectionPhysicIndexes = {};

  void initGameSelector() {
    for (var i = 0; i < widget.improvementPhysic.length; i++) {
      selectionPhysicIndexes.addAll({(i + 1).toString(): 1});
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                word.technical,
                style: textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GridView.builder(
                itemCount: widget.improvementTechnic.length,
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
                    isSelected:
                        userProvider.technicResponse.contains(index + 1),
                    onTap: () {
                      userProvider.setTechnicResponse(index + 1);
                    },
                    text: widget.improvementTechnic.values.elementAt(index),
                  );
                },
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                word.physical,
                style: textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    word.improvementPhysicDescription(
                        1, widget.improvementPhysicValue.length),
                    style: textTheme.displaySmall!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: ColorsPallete.grey80,
                    ),
                  ),
                  Text(
                    word.improvementPhysicDescriptionExp,
                    style: textTheme.displayMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 8,
                      color: ColorsPallete.grey70,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: widget.improvementPhysic.length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, impPhysicIndex) {
                  int index = int.parse(
                      selectionPhysicIndexes.keys.elementAt(impPhysicIndex));
                  return Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    child: TagWithDropdown(
                      dropdownList: List.generate(
                        widget.improvementPhysicValue.length,
                        (impValuePhysicIndex) =>
                            (impValuePhysicIndex + 1).toString(),
                      ),
                      tagText: widget.improvementPhysic.values
                          .elementAt(impPhysicIndex),
                      selectedValue: userProvider.physicResponse.isNotEmpty
                          ? widget.improvementPhysicValue[(userProvider
                                      .physicResponse[(index).toString()]!) -
                                  1]
                              .toString()
                          : null,
                      preffixText: "/${widget.improvementPhysicValue.length}",
                      onCallback: (dropIndex, value) {
                        setState(() {
                          if (userProvider.physicResponse.isNotEmpty) {
                            selectionPhysicIndexes.clear();
                            selectionPhysicIndexes
                                .addAll(userProvider.physicResponse);
                          }
                          selectionPhysicIndexes[index.toString()] =
                              (dropIndex + 1);
                        });
                        userProvider.setPhysicResponse(selectionPhysicIndexes);
                      },
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                word.tactical,
                style: textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GridView.builder(
                itemCount: widget.improvementTactic.length,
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
                    isSelected: userProvider.tacticResponse.contains(index + 1),
                    onTap: () {
                      userProvider.setTacticResponse(index + 1);
                    },
                    text: widget.improvementTactic.values.elementAt(index),
                  );
                },
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                word.mental,
                style: textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GridView.builder(
                itemCount: widget.improvementMental.length,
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
                    isSelected: userProvider.mentalResponse.contains(index + 1),
                    onTap: () {
                      userProvider.setMentalResponse(index + 1);
                    },
                    text: widget.improvementMental.values.elementAt(index),
                  );
                },
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      );
    });
  }
}
