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
  late List<TypeQuestionModel> filteredItems;
  bool _isExpanded = true;

  @override
  void initState() {
    super.initState();
    theTitle = widget.title;
    filteredItems = widget.questions;
  }

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
        backgroundColor: ColorsPallete.blue80,
        collapsedBackgroundColor: ColorsPallete.blue80,
        iconColor: Colors.white,
        collapsedIconColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        childrenPadding: EdgeInsets.zero,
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
          Theme.of(context).textTheme.displayLarge!.copyWith(
              color: Colors.white, fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding:
                const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0,top: 0),
            child: ListView.separated(
                padding: EdgeInsets.zero,
                separatorBuilder: (BuildContext context, int index) {
                  return const Divider(
                    color: ColorsPallete.blue60,
                    height: 0,
                  );
                },
                itemCount: filteredItems.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  return ListTile(
                    minTileHeight: 0,
                    contentPadding: const EdgeInsets.only(top: 8),
                    minVerticalPadding: 6,
                    visualDensity:
                        const VisualDensity(horizontal: -4, vertical: -4),
                    title: Text(
                      filteredItems[index].title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    subtitle: (filteredItems[index].subtitle.isNotEmpty)
                        ? ListView.builder(
                            padding: EdgeInsets.zero,
                            itemCount: filteredItems[index].subtitle.length,
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int indexSub) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 7.62),
                                child: Text(
                                  '•\t\t ${filteredItems[index].subtitle[indexSub]}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(
                                          color: ColorsPallete.gray10,
                                          fontWeight: FontWeight.bold),
                                ),
                              );
                            },
                          )
                        : null,
                  );
                }),
          )
        ]);
  }
}
