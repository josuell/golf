import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/screen/testing/models/tube_chart_model.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TubeChart extends StatefulWidget {
  final double containerHeight;
  final List<TubeChartModel> dataValues;
  final List<int> refenceValues;
  final int maxYAxisValue;
  final int minYAxisValue;
  final int barremPosition;
  final Color? primaryColor;
  final Color? secondaryColor;
  const TubeChart({
    super.key,
    required this.containerHeight,
    required this.dataValues,
    required this.maxYAxisValue,
    required this.minYAxisValue,
    required this.refenceValues,
    required this.barremPosition,
    this.primaryColor = ColorsPallete.orange60,
    this.secondaryColor = ColorsPallete.blue,
  });

  @override
  State<TubeChart> createState() => _TubeChartState();
}

class _TubeChartState extends State<TubeChart> {
  double containerHeight = 300;
  final ScrollController _firstController = ScrollController();
  final ScrollController _secondController = ScrollController();
  final ScrollController _thirdController = ScrollController();
  List<TubeChartModel> _dataValues = [];
  List<int> _referenceValues = [];
  int _maxYAxisValue = 0;
  int _minYAxisValue = 0;
  double _dataValuesHeight = 300;

  @override
  void initState() {
    super.initState();
    containerHeight = widget.containerHeight;
    _maxYAxisValue = widget.maxYAxisValue;
    _minYAxisValue = widget.minYAxisValue;
    _dataValues = widget.dataValues;
    _referenceValues = widget.refenceValues;
    _firstController.addListener(() {
      if (_secondController.hasClients && !_secondController.position.isScrollingNotifier.value) {
        _secondController.jumpTo(_firstController.offset);
        _thirdController.jumpTo(_firstController.offset);
      }
    });
  }

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    _thirdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return LayoutBuilder(builder: (context, constraints) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 35),
            child: SizedBox(
              height: _dataValuesHeight - 5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: _referenceValues.reversed.map((value) {
                  return Text(
                    value.toString(),
                    style: textTheme.displaySmall!.copyWith(fontSize: 8),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(
            width: 16,
          ),
          Expanded(
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 20,
                  right: 0,
                  child: SizedBox(
                    height: 30,
                    width: constraints.maxWidth,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      controller: _thirdController,
                      children: List.generate(_dataValues.length, (index) {
                        return Container(
                          alignment: Alignment.center,
                          width: 35,
                          child: RichText(
                            overflow: TextOverflow.clip,
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              text: "${_dataValues[index].xUpLabel} ",
                              style: textTheme.displaySmall!.copyWith(
                                fontSize: 8,
                                color: widget.primaryColor,
                              ),
                              children: [
                                TextSpan(
                                  text: _dataValues[index].index.toString(),
                                  style: textTheme.displaySmall!.copyWith(
                                    fontSize: 8,
                                    color: widget.primaryColor,
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                Positioned(
                  top: 30,
                  left: 20,
                  right: 0,
                  bottom: 45,
                  child: SizedBox(
                    width: constraints.maxWidth,
                    height: constraints.maxHeight,
                    child: LayoutBuilder(
                      builder: (context, tubeConstraints) {
                        if (_dataValuesHeight != tubeConstraints.maxHeight) {
                          SchedulerBinding.instance.addPostFrameCallback((_) {
                            setState(() {
                              _dataValuesHeight = tubeConstraints.maxHeight;
                            });
                          });
                        }
                        return Stack(
                          children: [
                            Positioned.fill(
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: _dataValues.length,
                                controller: _firstController,
                                shrinkWrap: true,
                                physics: const AlwaysScrollableScrollPhysics(
                                  parent: ClampingScrollPhysics(),
                                ),
                                itemBuilder: (context, index) {
                                  double value = _dataValues[index].value.toDouble();
                                  double barHeight = (value / 30) * (tubeConstraints.maxHeight);
                                  return SizedBox(
                                    width: 35,
                                    child: Stack(
                                      alignment: Alignment.bottomCenter,
                                      children: [
                                        Container(
                                          width: 15,
                                          clipBehavior: Clip.antiAlias,
                                          height: double.maxFinite,
                                          decoration: BoxDecoration(
                                            color: widget.secondaryColor!,
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                        ),
                                        // Purple bar positioned according to the value
                                        Positioned(
                                          bottom: valuePosition(barHeight, tubeConstraints.maxHeight),
                                          child: Container(
                                            clipBehavior: Clip.antiAlias,
                                            height: 25,
                                            width: 15,
                                            decoration: BoxDecoration(
                                              color: widget.primaryColor,
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
                // Static X-axis (bottom) reference
                Positioned(
                  bottom: 0,
                  left: 20,
                  right: 0,
                  child: SizedBox(
                    height: 50,
                    width: constraints.maxWidth,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const NeverScrollableScrollPhysics(),
                      controller: _secondController,
                      children: List.generate(_dataValues.length, (index) {
                        return Container(
                          alignment: Alignment.center,
                          width: 35,
                          child: Text(
                            _dataValues[index].xDownLabel,
                            maxLines: 3,
                            overflow: TextOverflow.clip,
                            style: textTheme.displaySmall!.copyWith(fontSize: 8, color: ColorsPallete.orange60, height: 1),
                            textAlign: TextAlign.center,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                Positioned(
                  top: 20,
                  left: 0,
                  bottom: 20,
                  child: Column(
                    children: [
                      Text(
                        _maxYAxisValue.toString(),
                        style: textTheme.displaySmall!.copyWith(fontSize: 8),
                      ),
                      Expanded(
                        child: Container(
                          width: 1.5,
                          height: double.maxFinite,
                          color: ColorsPallete.gray10,
                        ),
                      ),
                      Text(
                        _minYAxisValue.toString(),
                        style: textTheme.displaySmall!.copyWith(fontSize: 8),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 0,
                  left: 0,
                  bottom: 68 +
                      valuePosition(
                        (widget.barremPosition / 30) * (_dataValuesHeight),
                        _dataValuesHeight,
                      ),
                  child: Container(
                    width: double.maxFinite,
                    height: 1.5,
                    margin: const EdgeInsets.only(left: 5),
                    color: ColorsPallete.gray70,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  double valuePosition(double barHeight, double tubeHeight) {
    if ((barHeight - 25) <= 0) {
      return 0;
    } else if (barHeight - 25 >= tubeHeight) {
      return (tubeHeight - (containerHeight / 5));
    }
    return (barHeight - 25);
  }
}
