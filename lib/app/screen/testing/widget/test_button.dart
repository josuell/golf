import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/testing/test_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import '../../../widgets/dropdown/label_with_dropdown.dart';

class TestButton extends StatefulWidget {
  final TestModel test;
  final Function()? onStartTest;

  const TestButton(this.test, {this.onStartTest, super.key});

  @override
  State<TestButton> createState() => _TestButtonState();
}

class _TestButtonState extends State<TestButton> {
  late String title;
  List<String>? allTest;

  @override
  void initState() {
    super.initState();
    title = widget.test.titleTest;
    if (widget.test.levelType != null) {
      allTest = widget.test.levelType;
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold,color: ColorsPallete.blue80),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 8.0),
                child: Tooltip(
                  message: "test test",
                  triggerMode: TooltipTriggerMode.tap,
                  child: SizedBox(
                    width: 20,
                    child: Icon(
                      FontAwesomeIcons.circleQuestion,
                      size: 16,
                      color: ColorsPallete.blue80,
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (allTest != null)
            LabelWithDropdown(
              direction: Axis.horizontal,
              dropdownList: allTest!,
              onChange: (int index, int labelIndex) {

              },
              notAlignmentCenter: true,
            ),
          const Gap(9),
          CustomButton(
              backgroundColor: ColorsPallete.green80,
              text: Text(
                "Démarrer".toUpperCase(),
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white),
              ),
              onPressed: widget.onStartTest!)
        ],
      ),
    );
  }
}
