import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../models/testing/physic/test_step.dart';
import '../../../widgets/progress/custom_circular_progress.dart';

class EvaluatedPhysic extends StatefulWidget {
  final TestStep test;

  const EvaluatedPhysic( {required this.test, super.key});

  @override
  State<EvaluatedPhysic> createState() => _EvaluatedPhysicState();
}

class _EvaluatedPhysicState extends State<EvaluatedPhysic> {
  late TestStep test;

  @override
  void initState() {
    super.initState();
    test = widget.test;
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(
              Icons.check_circle,
              color: ColorsPallete.green60,
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  test.title,
                  style: textTheme.displayLarge!.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                /* todo jereo hoe aiz no tsara ametrahana anle selectedValue ao am test sa ao am detail
                Text(
                  test.selectedValue!,
                  style: textTheme.displaySmall!.copyWith(color: Colors.white),
                ),*/
              ],
            ),
          ],
        ),
        CustomCircularProgress(
          radius: 40,
          lineWidth: 8,
          textPadding: const EdgeInsets.all(0),
          percent: test.percentage,
          labelValue: "oko",//test.getPercentageString()!,
          labelIndicator: "%",
          labelIndicatorStyle: Theme.of(context).textTheme.labelSmall!.copyWith(color: Colors.white, fontSize: 12.8),
          backgroundColor: ColorsPallete.blue,
          labelValueStyle: Theme.of(context).textTheme.titleSmall!.copyWith(color: Colors.white, fontSize: 30),
          alignmentText: true,
          isAlignedHorizontally: true,
          color: ColorsPallete.purple60,
        ),
      ],
    );
  }
}
