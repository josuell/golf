import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../models/test/Test.dart';
import '../../../widgets/dropdown/label_with_dropdown.dart';
import '../../../widgets/progress/custom_circular_progress.dart';

class MyScore extends StatefulWidget {
  final Test test;
  const MyScore(this.test,{super.key});

  @override
  State<MyScore> createState() => _MyScoreState();
}

class _MyScoreState extends State<MyScore> {
  late Test test;

  @override
  void initState() {
    super.initState();
    test = widget.test;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            color: ColorsPallete.blue80,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Types de situations",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                  const Gap(8),
                  LabelWithDropdown(
                    direction: Axis.horizontal,
                    dropdownList: test.situationType!,
                    onChange: (int index, int labelIndex) {},
                    notAlignmentCenter: true,
                  ),
                  const Gap(32),
                  Card(

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Container(
                            color : ColorsPallete.green60,
                            child: const CustomCircularProgress(
                              labelValue: "28",
                              labelIndicator: "HCP",
                              color: ColorsPallete.blue80,
                              title: "index estimé",
                            ),
                          ),
                        ),
                        const Expanded(
                          child: CustomCircularProgress(
                            labelValue: "31",
                            labelIndicator: "",
                            title: "Total de points",
                            color: ColorsPallete.green60,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
