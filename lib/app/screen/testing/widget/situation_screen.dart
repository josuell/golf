import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/testing/situation_model.dart';
import 'package:inside_golf_mobile/app/models/testing/test_model.dart';

import '../../../../core/theme/color_pallete.dart';

class SituationScreen extends StatefulWidget {
  final TestModel testModel;

  const SituationScreen(this.testModel, {super.key});

  @override
  State<SituationScreen> createState() => _SituationScreenState();
}

class _SituationScreenState extends State<SituationScreen> {
  late List<SituationModel> situationType;
  late SituationModel situationModel;

  @override
  void initState() {
    super.initState();
    situationType = widget.testModel.situations!;
    situationModel = situationType.first;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Types de situations",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const Gap(8),
        Container(
          height: 48, // si possible
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<SituationModel>(
              value: situationType.first,
              icon: const Icon(Icons.keyboard_arrow_down_rounded),
              iconSize: 24,
              style: const TextStyle(
                  color: ColorsPallete.blue80,
                  fontWeight: FontWeight.bold,
                  fontSize: 20),
              borderRadius: const BorderRadius.all(Radius.circular(16)),
              onChanged: (SituationModel? value) {
                setState(() {
                  situationModel = value!;
                  widget.testModel.situationChoosen = value;
                });
              },
              isExpanded: true,
              items: situationType.map<DropdownMenuItem<SituationModel>>(
                  (SituationModel value) {
                return DropdownMenuItem<SituationModel>(
                  value: value,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                        alignment: Alignment.centerLeft,
                        child: Text(value.nameCourse)),
                  ),
                );
              }).toList(),
            ),
          ),
        )
      ],
    );
  }
}
