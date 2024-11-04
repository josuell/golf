import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class ExpansionTileQuestion extends StatefulWidget {
  final String title;
  final List<String> questions;

  const ExpansionTileQuestion(this.title, this.questions, {super.key});

  @override
  State<ExpansionTileQuestion> createState() => _ExpansionTileQuestionState();
}

class _ExpansionTileQuestionState extends State<ExpansionTileQuestion> {
  late String theTitle;
  late List<String> theQuestions;
  bool _isExpanded = true;

  @override
  void initState() {
    super.initState();
    theTitle = widget.title;
    theQuestions = widget.questions;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14.0),
      child: ExpansionTile(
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
          style: const TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
        ),
        children: const [

          Text("sous titre 1",  maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
          Text("sous titre 2",  maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white,fontWeight: FontWeight.w500),),
          Text("normal text",  maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white),),
        ],
      ),
    );
  }
}
