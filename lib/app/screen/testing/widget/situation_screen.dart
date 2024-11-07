import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../widgets/dropdown/label_with_dropdown.dart';

class SituationScreen extends StatefulWidget {
  final List<String> situationType;
  const SituationScreen(this.situationType,{super.key});

  @override
  State<SituationScreen> createState() => _SituationScreenState();
}

class _SituationScreenState extends State<SituationScreen> {
  late List<String> situationType;

  @override
  void initState() {
    super.initState();
    situationType = widget.situationType;
  }

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Types de situations",
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const Gap(8),
        LabelWithDropdown(
          direction: Axis.horizontal,
          dropdownList: situationType,
          onChange: (int index, int labelIndex) {},
          notAlignmentCenter: true,
        ),
      ],
    );
  }
}
