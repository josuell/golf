import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/theme/color_pallete.dart';

class DropdownScore extends StatefulWidget {
  final List<Map<String, List<int?>>> score;
  final Function(String key, int? value) onItemSelected;
  final Map<String, int?>? initialScores;

  const DropdownScore(this.score, {super.key, required this.onItemSelected, this.initialScores});

  @override
  State<DropdownScore> createState() => _DropdownScoreState();
}

class _DropdownScoreState extends State<DropdownScore> {
  late List<Map<String, List<int?>>> score;
  late Map<String, int?> selectedScores;
  bool areScoresValid = false;

  @override
  void initState() {
    super.initState();
    score = widget.score;
    if (widget.initialScores != null) {
      selectedScores = widget.initialScores!;
    } else {
      selectedScores = {for (var map in score.first.entries) map.key: null};
    }
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(.95),
      ),
      child: Flexible(
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            crossAxisSpacing: 10.0,
            mainAxisSpacing: 5.0,
          ),
          shrinkWrap: true,
          itemCount: score.first.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            final entry = score.first.entries.elementAt(index);
            final key = entry.key;
            final values = entry.value;

            return Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Flexible(
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          key,
                          style: Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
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
                    child: DropdownButton<int>(
                      value: selectedScores[key],
                      hint: const Padding(
                        padding: EdgeInsets.all(6),
                        child: Text("-"),
                      ),
                      icon: const Icon(Icons.keyboard_arrow_down_rounded),
                      iconSize: 24,
                      iconEnabledColor: ColorsPallete.blue80,
                      iconDisabledColor: ColorsPallete.blue80,
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                            color: ColorsPallete.blue90,
                            fontWeight: FontWeight.bold,
                          ),
                      borderRadius: const BorderRadius.all(Radius.circular(16)),
                      onChanged: (int? value) {
                        setState(() {
                          selectedScores[key] = value;
                        });
                        widget.onItemSelected(key, value);
                      },
                      isExpanded: true,
                      items: values.map((int? value) {
                        return DropdownMenuItem<int>(
                          value: value,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Text(value.toString()),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
