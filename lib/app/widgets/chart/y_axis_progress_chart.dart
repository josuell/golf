import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/progress/custom_linear_progress.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class YAxisProgressChart extends StatefulWidget {
  final List<String> yAxisValue;
  final List<double?> progressValue;

  const YAxisProgressChart({
    super.key,
    required this.yAxisValue,
    required this.progressValue,
  });

  @override
  State<YAxisProgressChart> createState() => _YAxisProgressChartState();
}

class _YAxisProgressChartState extends State<YAxisProgressChart> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Column(
            children: List.generate(
              widget.yAxisValue.length + 1,
              (index) {
                if (index == widget.yAxisValue.length) {
                  return Row(
                    children: [
                      const SizedBox(
                        width: 60,
                      ),
                      Expanded(
                        child: Container(
                          height: 2,
                          color: ColorsPallete.gray,
                        ),
                      ),
                    ],
                  );
                }
                return SizedBox(
                  height: 50,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 50,
                        child: Text(
                          widget.yAxisValue[index],
                          textAlign: TextAlign.center,
                          style: textTheme.displaySmall!.copyWith(
                            fontSize: 10,
                            color: ColorsPallete.gray60,
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Container(
                        height: double.maxFinite,
                        width: 2,
                        margin:
                            index == 0 ? const EdgeInsets.only(top: 15) : null,
                        color: ColorsPallete.gray,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Expanded(
                        child: CustomLinearProgress(
                          lineHeight: 18,
                          value: widget.progressValue[index] ?? 0,
                          textColor: widget.progressValue[index] == null
                              ? ColorsPallete.gray20
                              : ColorsPallete.orange60,
                          text: widget.progressValue[index] != null
                              ? word.percentOfGoals(
                                  widget.progressValue[index]!,
                                )
                              : word.noGoal,
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
