import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../widgets/progress/custom_circular_progress.dart';

class EvaluatedPhysic extends StatefulWidget {
  final String testName;
  const EvaluatedPhysic(this.testName,{super.key});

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
   double availableWidth = MediaQuery.of(context).size.width * 0.4;
   double itemSize = availableWidth / 2.5;
    return ListTile(
      title: const Text("Test"),
      subtitle: Text(testName),
      leading: const Icon(Icons.check_circle,color: ColorsPallete.green60,),
      trailing:CustomCircularProgress(
        radius: itemSize,
        lineWidth: 16,
        textPadding:
        const EdgeInsets.only(top: 16.0, bottom: 16.3),
        labelValue: "60",
        labelIndicator: "%",
        labelIndicatorStyle: Theme.of(context)
            .textTheme
            .labelSmall!
            .copyWith(color: Colors.white, fontSize: 12.8),
        backgroundColor: ColorsPallete.blue,
        labelValueStyle: Theme.of(context)
            .textTheme
            .titleLarge!
            .copyWith(color: Colors.white, fontSize: 36),
        title: "Votre résultat",
        alignmentText: true,
        isAlignedHorizontally: true,
        titleStyle: Theme.of(context)
            .textTheme
            .displayLarge!
            .copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        color: ColorsPallete.purple60,
      ),
    );
  }
}
