import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../widgets/progress/custom_circular_progress.dart';

class EvaluatedPhysic extends StatefulWidget {
  final int numberTest;
  final String testName;

  const EvaluatedPhysic(this.numberTest, this.testName, {super.key});

  @override
  State<EvaluatedPhysic> createState() => _EvaluatedPhysicState();
}

class _EvaluatedPhysicState extends State<EvaluatedPhysic> {
  late String testName;

  @override
  void initState() {
    super.initState();
    testName = widget.testName;
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return  Row(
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
                  "Test ${widget.numberTest}",
                  style: textTheme.titleLarge!.copyWith(color: Colors.white),
                ),
                Text(
                  testName,
                  style: textTheme.displaySmall!.copyWith(color: Colors.white),
                ),
              ],
            ),
          ],
        ),
        CustomCircularProgress(
          radius: 40,
          lineWidth: 8,
          textPadding: const EdgeInsets.all(0), // Ajustez les paddings
          labelValue: "60",
          labelIndicator: "%",
          labelIndicatorStyle: Theme.of(context)
              .textTheme
              .labelSmall!
              .copyWith(color: Colors.white, fontSize: 12.8),
          backgroundColor: ColorsPallete.blue,
          labelValueStyle: Theme.of(context)
              .textTheme
              .titleSmall!
              .copyWith(color: Colors.white, fontSize: 30),
          alignmentText: true,
          isAlignedHorizontally: true,
          color: ColorsPallete.purple60,
        ),
      ],
    );
  }
}
