import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../models/type_question.dart';

class ExpansionTileQuestion extends StatefulWidget {
  final String title;
  final List<TypeQuestion> questions;

  const ExpansionTileQuestion(this.title, this.questions, {super.key});

  @override
  State<ExpansionTileQuestion> createState() => _ExpansionTileQuestionState();
}

class _ExpansionTileQuestionState extends State<ExpansionTileQuestion> {
  late String theTitle;
  late List<TypeQuestion> theQuestions;
  bool _isExpanded = true;

  @override
  void initState() {
    super.initState();
    theTitle = widget.title;
    theQuestions = widget.questions;
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> textWidgets = [];

    for (var entry in theQuestions) {
      int key = entry.type;

      double fontSize = 18 - ((key % 2 == 0) ? key + 2 : key + 1).toDouble();

      fontSize = fontSize < 10 ? 10 : fontSize;

      textWidgets.add(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                entry.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: fontSize,
                ),
              ),
            ),
            Container(
              height: 1,
              color: ColorsPallete.blue60,
              margin: const EdgeInsets.symmetric(horizontal: 16),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ExpansionTile(
          backgroundColor: ColorsPallete.blue80,
          collapsedBackgroundColor: ColorsPallete.blue80,
          iconColor: Colors.white,
          collapsedIconColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView.separated(
                  separatorBuilder: (BuildContext context, int index) =>
                      const Divider(
                        color: ColorsPallete.blue60,
                      ),
                  itemCount: theQuestions.length,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    int key = theQuestions[index].type;
                    double fontSize = 18 - ((key % 2 == 0) ? key + 2 : key + 1).toDouble();

                    fontSize = fontSize < 10 ? 10 : fontSize;
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        theQuestions[index].title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: fontSize,
                        ),
                      ),
                    );
                  }),
            )
          ]
          // [  Padding(
          //   padding: const EdgeInsets.only(left:16.0),
          //   child: Column(
          //     crossAxisAlignment: CrossAxisAlignment.start,
          //     children: textWidgets,
          //   ),
          // ),]
          ),
    );
  }
}
