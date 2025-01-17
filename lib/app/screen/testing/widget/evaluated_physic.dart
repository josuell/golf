import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../models/testing/physic/test_step.dart';
import '../../../widgets/avatar/network_circle_avatar.dart';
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
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              test.imageUrl.isNotEmpty?_profileImage(test.imageUrl):buildCheckCircleIcon(),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      test.title,
                      style: textTheme.displayLarge!.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    Text(
                      test.testName,
                      // maxLines: 4,
                      // overflow: TextOverflow.ellipsis,
                      style: textTheme.displayLarge!.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          width: 16,
        ),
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
          padding: EdgeInsets.zero,
          labelValueStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Colors.white,
              ),
          alignmentText: true,
          isAlignedHorizontally: true,
          color: ColorsPallete.purple60,
        ),
      ],
    );
  }
  NetworkCircleAvatar _profileImage(String imageUrl) {
    return NetworkCircleAvatar(
      size: 37,
      borderColor: ColorsPallete.white,
      imageUrl: imageUrl,
    );
  }

  Icon buildCheckCircleIcon() {
    return const Icon(
      Icons.check_circle,
      color: ColorsPallete.green60,
    )
    ;
  }
}
