import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../models/testing/physic/test_step.dart';
import '../../../widgets/progress/custom_circular_progress.dart';

class EvaluatedPhysic extends StatefulWidget {
  final TestStep test;

  const EvaluatedPhysic({required this.test, super.key});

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
    double width = MediaQuery.of(context).size.width;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Partie gauche
        Expanded(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildCheckCircleIcon(),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      test.title,
                      style: textTheme.displayLarge!.copyWith(
                          color: Colors.white, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,  // Pour éviter le débordement du texte
                      maxLines: 1,  // Limite le texte à une ligne
                    ),
                    Text(
                      test.testName,
                      maxLines: 4, // Limite à deux lignes
                      overflow: TextOverflow.ellipsis,  // Pour éviter le débordement
                      style: textTheme.displayLarge!.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Partie droite avec le progress bar
        CustomCircularProgress(
          radius: 40,
          lineWidth: 8,
          textPadding: const EdgeInsets.all(0),
          percent: test.percentage! / 100,
          labelValue: test.percentage!.toInt().toString(),
          labelIndicator: "%",
          labelIndicatorStyle: Theme.of(context).textTheme.displaySmall!.copyWith(
            color: Colors.white,
          ),
          backgroundColor: ColorsPallete.blue,
          labelValueStyle: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Colors.white,
            fontSize: (test.percentage! == 100) ? width / 14 : width / 11,
          ),
          alignmentText: true,
          isAlignedHorizontally: true,
          color: ColorsPallete.purple60,
        ),
      ],
    );
  }

  Icon buildCheckCircleIcon() {
    return const Icon(
      Icons.check_circle,
      color: ColorsPallete.green60,
    );
  }
}
