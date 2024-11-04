import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../widgets/dropdown/label_with_dropdown.dart';

class TestButton extends StatefulWidget {
  final String title;
  final List<String> typeTest;

  const TestButton(this.title, this.typeTest, {super.key});

  @override
  State<TestButton> createState() => _TestButtonState();
}

class _TestButtonState extends State<TestButton> {
  late String aTitle;
  late List<String> allTest;

  @override
  void initState() {
    super.initState();
    aTitle = widget.title;
    allTest = widget.typeTest;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            aTitle,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          LabelWithDropdown(
            direction: Axis.horizontal,
            dropdownList: allTest,
            onChange: (int index, int labelIndex) {},
            alignment: MainAxisAlignment.start,
          ),
          const Gap(17),
          CustomButton(
            backgroundColor: ColorsPallete.green80,
              text: Text(
                "Démarrer".toUpperCase(),
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white),
              ),
              onPressed: () {})
        ],
      ),
    );
  }
}
