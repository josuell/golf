import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
import '../../../widgets/progress/custom_circular_progress.dart';
import 'index_estime.dart';

class IndexScreen extends StatefulWidget {
  const IndexScreen({super.key});

  @override
  State<IndexScreen> createState() => _IndexScreenState();
}

class _IndexScreenState extends State<IndexScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<TestingProvider>(builder: (context, testingProvider, _) {
      return SizedBox(
        width: double.infinity,
        child: Card(
          color: ColorsPallete.blue,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Expanded(child: IndexEstime()),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 1,
                      height: 100,
                      color: ColorsPallete.blue80,
                    ),
                  ],
                ),
                Expanded(
                  child: CustomCircularProgress(
                    radius: 40,
                    lineWidth: 10,
                    padding: EdgeInsets.zero,
                    percent: double.parse((testingProvider.getPercentage()).toString()),
                    textPadding: const EdgeInsets.all(0.0),
                    labelValue: testingProvider.points.toString(),
                    labelIndicator: "",
                    labelIndicatorStyle: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold, fontSize: 32),
                    backgroundColor: ColorsPallete.blue10,
                    title: (testingProvider.optionModel != null && testingProvider.optionModel!.isStroke) ? word.totalCoup : word.totalPoint,
                    titleStyle: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
                    color: (testingProvider.optionModel != null && testingProvider.optionModel!.isStroke)
                        ? ColorsPallete.orange90
                        : ColorsPallete.green60,
                  ),
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
