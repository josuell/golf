import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';

class SituationScreen extends StatefulWidget {
  final List<Map<String, String>> situations;
  final Function(String value) onItemSelected;

  const SituationScreen(this.situations, this.onItemSelected, {super.key});

  @override
  State<SituationScreen> createState() => _SituationScreenState();
}

class _SituationScreenState extends State<SituationScreen> {
  List<String> situationValues = [];
  late String situationModel;

  @override
  void initState() {
    super.initState();

    situationValues = widget.situations.map((map) => map["value"]!).toList();
    situationModel = situationValues.first;
    int idKey = situationValues.indexOf(situationModel);
    String key = getKeyByValue(idKey);
    widget.onItemSelected(key);
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          word.typeSituation,
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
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
            child: DropdownButton<String>(
              value: situationModel,
              icon: const Padding(
                padding: EdgeInsets.only(right: 16.0),
                child: Icon(Icons.keyboard_arrow_down_rounded),
              ),
              iconSize: 24,
              iconEnabledColor: ColorsPallete.blue80,
              iconDisabledColor: ColorsPallete.blue80,
              style:
                  Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
              borderRadius: const BorderRadius.all(Radius.circular(16)),
              onChanged: (String? value) {
                setState(() {
                  situationModel = value ?? situationModel;
                  int idKey = situationValues.indexOf(value!);
                  String key = getKeyByValue(idKey);
                  widget.onItemSelected(key);
                });
              },
              isExpanded: true,
              items: situationValues.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: Container(alignment: Alignment.centerLeft, child: Text(entry)),
                  ),
                );
              }).toList(),
            ),
          ),
        )
      ],
    );
  }

  String getKeyByValue(int idKey) {
    List<String> situationKeys = widget.situations.map((map) => map["key"]!).toList();
    return situationKeys[idKey];
  }
}
