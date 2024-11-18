import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../widgets/progress/custom_circular_progress.dart';

class EvaluatedPhysic extends StatefulWidget {
  final int numberTest;
  final String testName;
  const EvaluatedPhysic(this.numberTest,this.testName,{super.key});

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
   double availableWidth = MediaQuery.of(context).size.width * 0.4;
   double itemSize = availableWidth / 3.5;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center, // Aligne verticalement tous les widgets
      children: [
        const Icon(
          Icons.check_circle,
          color: ColorsPallete.green60,
        ), // L'icône à gauche
        const SizedBox(width: 16), // Espacement entre l'icône et le texte
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Texte aligné à gauche
            mainAxisAlignment: MainAxisAlignment.center, // Centre verticalement
            children: [
              Text(
                "Test ${widget.numberTest}",
                style: textTheme.titleLarge!.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 4), // Espacement entre le titre et le sous-titre
              Text(
                testName,
                style: textTheme.displaySmall!.copyWith(color: Colors.white),
              ),
            ],
          ),
        ),
        /*CustomCircularProgress(
          radius: itemSize,
          lineWidth: 10,
          textPadding: const EdgeInsets.only(top: 16.0, bottom: 16.3),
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
        ),*/
      ],
    );
  }
}
