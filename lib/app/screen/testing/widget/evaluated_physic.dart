import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';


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
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Icon(
          Icons.check_circle,
          color: ColorsPallete.green60,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Test ${widget.numberTest}",
                style: textTheme.titleLarge!.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 4),
              Text(
                testName,
                style: textTheme.displaySmall!.copyWith(color: Colors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
