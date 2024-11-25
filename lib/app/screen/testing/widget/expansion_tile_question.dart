import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/testing/type_question_model.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class ExpansionTileQuestion extends StatefulWidget {
  final String title;
  final List<TypeQuestionModel> questions;

  const ExpansionTileQuestion(this.title, this.questions, {super.key});

  @override
  State<ExpansionTileQuestion> createState() => _ExpansionTileQuestionState();
}

class _ExpansionTileQuestionState extends State<ExpansionTileQuestion> {
  late String theTitle;
  late List<TypeQuestionModel> theQuestions;
  bool _isExpanded = true;

  @override
  void initState() {
    super.initState();
    theTitle = widget.title;
    theQuestions = widget.questions;
  }

  @override
  Widget build(BuildContext context) {
    final List<TypeQuestionModel> filteredItems = theQuestions.sublist(1);
    return ExpansionTile(
        backgroundColor: ColorsPallete.blue80,
        collapsedBackgroundColor: ColorsPallete.blue80,
        iconColor: Colors.white,
        collapsedIconColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        collapsedShape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16))),
        initiallyExpanded: _isExpanded,
        onExpansionChanged: (expanded) {
          setState(() {
            _isExpanded = expanded;
          });
        },
        title: Text(
          theTitle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style:
              const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        children: [
          /*todo : refact this listTile
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ListView.separated(
                separatorBuilder: (BuildContext context, int index) {
                  if (filteredItems[index].level == 4) {
                    return const SizedBox.shrink();
                  }
                  return const Divider(
                    color: ColorsPallete.blue60,
                  );
                },
                itemCount: filteredItems.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  int key = filteredItems[index].level;
                  double fontSize =
                      18 - ((key % 2 == 0) ? key + 2 : key + 1).toDouble();
                  fontSize = fontSize < 10 ? 10 : fontSize;
                  return Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      filteredItems[index].value,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: (filteredItems[index].level == 4)?Theme.of(context).textTheme.displaySmall!.copyWith(color: ColorsPallete.gray10,fontWeight: FontWeight.bold)
                          :Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.white,fontWeight: FontWeight.bold),
                    ),
                  );
                }),
          )*/
        ]);
  }
}
