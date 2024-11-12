import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/testing/putting_point_model.dart';
import 'package:inside_golf_mobile/app/models/testing/score_model.dart';

import '../../../../core/theme/color_pallete.dart';

class PuttingScore extends StatefulWidget {
  final List<ScoreModel> score;

  const PuttingScore(this.score, {super.key});

  @override
  State<PuttingScore> createState() => _PuttingScoreState();
}

class _PuttingScoreState extends State<PuttingScore> {
  late List<ScoreModel> score;
  PuttingPointModel? pointSelected;

  @override
  void initState() {
    super.initState();
    score = widget.score;
    pointSelected = score[0].score.first;
  }

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 5.0,
        ),
        shrinkWrap: true,
        itemCount: score.length,
        itemBuilder: (BuildContext context, int index) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Flexible(
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        score[index].label,
                        style: Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.white,fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(4),
              Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<PuttingPointModel>(
                    value: score[index].myScore??score[index].score.first,
                    icon: const Padding(
                      padding: EdgeInsets.only(right: 16.0),
                      child: Icon(Icons.keyboard_arrow_down_rounded),
                    ),
                    iconSize: 24,
                   iconEnabledColor: ColorsPallete.blue80,
                   iconDisabledColor: ColorsPallete.blue80,
                   style: Theme.of(context).textTheme.displayLarge!.copyWith(color: ColorsPallete.blue90,fontWeight: FontWeight.bold),
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                    onChanged: (PuttingPointModel? value) {
                      setState(() {
                        score[index].myScore = value!;
                      });
                    },
                    isExpanded: true,
                    items: score[index]
                        .score
                        .map<DropdownMenuItem<PuttingPointModel>>((PuttingPointModel value) {
                      return DropdownMenuItem<PuttingPointModel>(
                        value: value,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Container(
                              alignment: Alignment.center,child: Text("${value.point}")),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
