import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/testing/situation_model.dart';

import '../../../../core/theme/color_pallete.dart';

class SituationScreen extends StatefulWidget {
  final List<SituationModel> situations;

  const SituationScreen(this.situations, {super.key});

  @override
  State<SituationScreen> createState() => _SituationScreenState();
}

class _SituationScreenState extends State<SituationScreen> {
  late List<SituationModel> situationType;
  late SituationModel situationModel;

  @override
  void initState() {
    super.initState();
    situationType = widget.situations;
    situationModel = situationType.first;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text(
          "Types de situations",
          style: Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.white,fontWeight: FontWeight.bold),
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
              iconEnabledColor: ColorsPallete.blue80,
              iconDisabledColor: ColorsPallete.blue80,
              style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
              borderRadius: const BorderRadius.all(Radius.circular(16)),
              onChanged: (SituationModel? value) {
                setState(() {
                  situationModel = value!;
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
