import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/test/putting_point.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../models/test/score.dart';

class PuttingScore extends StatefulWidget {
  final List<Score> score;

  const PuttingScore(this.score, {super.key});

  @override
  State<PuttingScore> createState() => _PuttingScoreState();
}

class _PuttingScoreState extends State<PuttingScore> {
  late List<Score> score;
  PuttingPoint? pointSelected;

  @override
  void initState() {
    super.initState();
    score = widget.score;
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        crossAxisSpacing: 5.0,
        mainAxisSpacing: 5.0,
      ),
      shrinkWrap: true,
      itemCount: score.length,
      itemBuilder: (BuildContext context, int index) {
        return Column(
          // mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  score[index].label,
                  style: const TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Expanded(
              child: Container(
                height: 48,// si possible
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<PuttingPoint>(
                    value: score[index].score.first,
                    icon: const Icon(Icons.keyboard_arrow_down_rounded),
                    iconSize: 24,
                    style: const TextStyle(color: ColorsPallete.blue80,fontWeight: FontWeight.bold,fontSize: 20),
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                    onChanged: (PuttingPoint? value) {
                      setState(() {
                        pointSelected = value!;
                      });
                    },
                    isExpanded: true,
                    items: score[index]
                        .score
                        .map<DropdownMenuItem<PuttingPoint>>((PuttingPoint value) {
                      return DropdownMenuItem<PuttingPoint>(
                        value: value,
                        child: Container(
                            alignment: Alignment.center,child: Text("${value.point}")),
                      );
                    }).toList(),
                  ),
                ),
              ),
            )
          ],
        );
      },
    );
  }
}
