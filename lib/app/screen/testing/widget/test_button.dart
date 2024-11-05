import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../widgets/dropdown/label_with_dropdown.dart';

class TestButton extends StatefulWidget {
  final String title;
  final List<String>? typeTest;

  const TestButton(this.title, {this.typeTest, super.key});

  @override
  State<TestButton> createState() => _TestButtonState();
}

class _TestButtonState extends State<TestButton> {
  late String aTitle;
  List<String>? allTest;

  @override
  void initState() {
    super.initState();
    aTitle = widget.title;
    if (widget.typeTest != null) {
      allTest = widget.typeTest;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  aTitle,
                  style: const TextStyle(fontWeight: FontWeight.bold,color: ColorsPallete.blue80),
                ),
                const Tooltip(
                  message: "test test",
                  triggerMode: TooltipTriggerMode.tap,
                  child: SizedBox(
                    width: 20,
                    child: Icon(
                      FontAwesomeIcons.circleQuestion,
                      size: 22,
                      color: ColorsPallete.blue80,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (allTest != null)
            LabelWithDropdown(
              direction: Axis.horizontal,
              dropdownList: allTest!,
              onChange: (int index, int labelIndex) {},
              alignmentCenter: true,
            ),
          const Gap(9),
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
