import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/models/testing/home/stats_value_model.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TubeChart extends StatefulWidget {
  final double containerHeight;
  final List<StatsValueModel> dataValues;
  final List<int> refenceValues;
  final String topYAxis;
  final String bottomYAxis;
  final String fontFamilyBottom;
  final FontWeight? fontWeight;
  final int barremPosition;
  final Color? primaryColor;
  final Color? secondaryColor;
  final double? tubeSpace;
  final double? tubeWidth;
  final double? tubeIndicationHeight;
  final bool? isPhysic;
  const TubeChart({
    super.key,
    required this.containerHeight,
    required this.dataValues,
    required this.topYAxis,
    required this.bottomYAxis,
    required this.refenceValues,
    required this.barremPosition,
    this.primaryColor = ColorsPallete.orange60,
    this.secondaryColor = ColorsPallete.blue,
    this.tubeSpace = 35,
    this.tubeWidth = 20,
    this.tubeIndicationHeight = 25,
    this.fontFamilyBottom = 'roboto',
    this.fontWeight,
    this.isPhysic
  });

  @override
  State<TubeChart> createState() => _TubeChartState();
}

class _TubeChartState extends State<TubeChart> {
  double containerHeight = 300;
  final ScrollController _firstController = ScrollController();
  final ScrollController _secondController = ScrollController();
  final ScrollController _thirdController = ScrollController();
  List<StatsValueModel> _dataValues = [];
  List<int> _referenceValues = [];
  String _topYAxis = "";
  String _bottomYAxis = "";
  String _fontFamilyBottom = "";
  double _dataValuesHeight = 300;

  @override
  void initState() {
    super.initState();
    containerHeight = widget.containerHeight;
    _topYAxis = widget.topYAxis;
    _bottomYAxis = widget.bottomYAxis;
    _dataValues = widget.dataValues;
    _fontFamilyBottom = widget.fontFamilyBottom;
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
                    style: textTheme.displaySmall!.copyWith(fontSize: 12),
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
                        return _dataValues[index].value == null
                            ? Container(width: widget.tubeSpace)
                            : Container(
                                alignment: Alignment.bottomCenter,
                                width: widget.tubeSpace,
                                child: RichText(
                                  overflow: TextOverflow.clip,
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    text: _dataValues[index].value!.toStringAsFixed(1),
                                    style: textTheme.displaySmall!.copyWith(
                                      fontSize: 9,
                                      color: widget.primaryColor,
                                        fontFamily: "Roboto"
                                    ),
                                    children: [
                                      TextSpan(
                                        text: _dataValues[index].index.toString(),
                                        style: textTheme.displaySmall!.copyWith(
                                          fontSize: 9,
                                          color: widget.primaryColor,
                                            fontFamily: "Roboto"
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
                  top: 35,
                  left: 20,
                  right: 0,
                  bottom: 45,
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
                                double? value = _dataValues[index].value;
                                return SizedBox(
                                  width: widget.tubeSpace,
                                  child: Stack(
                                    alignment: Alignment.bottomCenter,
                                    children: [
                                      Container(
                                        width: widget.tubeWidth,
                                        clipBehavior: Clip.antiAlias,
                                        height: double.maxFinite,
                                        decoration: BoxDecoration(
                                          color: widget.secondaryColor!,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                      // Purple bar positioned according to the value
                                      value != null
                                          ? Positioned(
                                              bottom: valuePosition(value, tubeConstraints.maxHeight),
                                              child: Container(
                                                clipBehavior: Clip.antiAlias,
                                                height: widget.tubeIndicationHeight,
                                                width: widget.tubeWidth,
                                                decoration: BoxDecoration(
                                                  color: (widget.isPhysic!=null && widget.isPhysic!)?(value<50)?ColorsPallete.red40:(value<75)?ColorsPallete.orange60:ColorsPallete.green90:widget.primaryColor,
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                              ),
                                            )
                                          : Container(),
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
                          width: widget.tubeSpace,
                          child: Text(
                            (_dataValues[index].shortName!=null && _dataValues[index].shortName!.isNotEmpty)?_dataValues[index].shortName!:_dataValues[index].reference,
                            maxLines: 3,
                            overflow: TextOverflow.clip,
                            style: textTheme.displaySmall!.copyWith(fontSize: 12, color: widget.primaryColor, height: 1,fontFamily: _fontFamilyBottom,fontWeight: widget.fontWeight),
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
                        _topYAxis,
                        style: textTheme.displaySmall!.copyWith(fontSize: 12),
                      ),
                      Expanded(
                        child: Container(
                          width: 1.5,
                          height: double.maxFinite,
                          color: ColorsPallete.gray10,
                        ),
                      ),
                      Text(
                        _bottomYAxis,
                        style: textTheme.displaySmall!.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 0,
                  left: 0,
                  bottom: 50 + ((_dataValuesHeight * widget.barremPosition.toDouble()) / widget.refenceValues.last),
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

  double valuePosition(double value, double tubeHeight) {
    double position = ((tubeHeight * value) / widget.refenceValues.last);
    if (position <= widget.tubeIndicationHeight! / 3) {
      return 0;
    } else if (position >= tubeHeight) {
      return tubeHeight - widget.tubeIndicationHeight!;
    }
    return position - (widget.tubeIndicationHeight! / 3);
  }
}
