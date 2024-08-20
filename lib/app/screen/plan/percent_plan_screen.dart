import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/square_image_button.dart';
import 'package:inside_golf_mobile/app/widgets/chart/y_axis_progress_chart.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_view.dart';
import 'package:inside_golf_mobile/app/widgets/progress/custom_circular_progress.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:provider/provider.dart';

class PercentPlanScreen extends StatefulWidget {
  final DateTime startWeek;
  final DateTime endWeek;
  const PercentPlanScreen({
    super.key,
    required this.startWeek,
    required this.endWeek,
  });

  @override
  State<PercentPlanScreen> createState() => _PercentPlanScreenState();
}

class _PercentPlanScreenState extends State<PercentPlanScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int currentTagIndex = 0;
  GameSector gameSectorSelected = GameSector.putting;

  List<GameSector> tagList = [
    GameSector.putting,
    GameSector.autGreen,
    GameSector.attGreen,
    GameSector.faceoff,
  ];
  List<String> tagImageList = [
    AppImageAssets.putter1,
    AppImageAssets.putter2,
    AppImageAssets.putter3,
    AppImageAssets.putter4,
  ];

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await getStats(gameSectorSelected);
    });
  }

  Future<void> getStats(GameSector gameSector) async {
    Provider.of<PlanProvider>(context, listen: false).userProgress(
      weekStart: widget.startWeek,
      weekEnd: widget.endWeek,
      gameSector: gameSector,
    );
  }

  String gameSectorName(GameSector gameSector, AppLocalizations word) {
    switch (gameSector) {
      case GameSector.putting:
        return word.putting;
      case GameSector.autGreen:
        return word.autGreen;
      case GameSector.attGreen:
        return word.attGreen;
      case GameSector.faceoff:
        return word.faceOff;
      default:
        return word.putting;
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    final months = word.months.split(".").toList();
    final days = word.days.split(".").toList();
    return Consumer<PlanProvider>(
      builder: (context, planProvider, _) {
        SchedulerBinding.instance.addPostFrameCallback(
          (_) {
            if (planProvider.hasError) {
              planProvider.resetError();
              DialogUtils.showMessageDialog(
                context,
                text: word.taskUnresolved,
                dialogType: DialogType.error,
                primaryButtonText: word.ok,
                primaryButtonColor: ColorsPallete.green60,
                autoCloseOnPrimaryButtonClicked: true,
                addCancelButton: true,
                primaryButtonAction: (ctx) {
                  getStats(gameSectorSelected);
                },
              );
            }
          },
        );
        return LoaderWrapper(
          isLoading: planProvider.isLoading,
          child: Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  CustomAppBar(title: word.percentOfTraining),
                  Expanded(
                    child: CustomTabView(
                      controller: _tabController,
                      marginTop: 60,
                      topWidget: Container(
                        height: 80,
                        margin: const EdgeInsets.only(top: 24, bottom: 10),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: tagList.length,
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemBuilder: (context, index) {
                            return Container(
                              margin: const EdgeInsets.only(left: 8, right: 4),
                              child: SquareImageButton(
                                text: gameSectorName(tagList[index], word),
                                isSelected: currentTagIndex == index,
                                image: tagImageList[index],
                                onPressed: () {
                                  setState(() {
                                    currentTagIndex = index;
                                    gameSectorSelected = tagList[index];
                                  });
                                  getStats(tagList[index]);
                                },
                              ),
                            );
                          },
                        ),
                      ),
                      items: [
                        TabItem(
                          text: word.dayWord,
                          widget: SingleChildScrollView(
                            child: Column(
                              children: [
                                YAxisProgressChart(
                                  yAxisValue: days,
                                  progressValue: List.generate(
                                    days.length,
                                    (index) {
                                      double? percentValue;
                                      if (planProvider.percentPlan.daily !=
                                              null &&
                                          planProvider
                                              .percentPlan.daily!.isNotEmpty) {
                                        for (var element in planProvider
                                            .percentPlan.daily!) {
                                          if (index ==
                                              (element.dayIndex! - 1)) {
                                            percentValue = (element.data!
                                                    .totalProgressPercentage! /
                                                100);
                                          } else {
                                            percentValue = null;
                                          }
                                        }
                                      }
                                      return percentValue;
                                    },
                                  ),
                                ),
                                totalStatisticsValue(word, textTheme),
                              ],
                            ),
                          ),
                        ),
                        TabItem(
                          text: word.weekWord,
                          widget: SingleChildScrollView(
                            child: Column(
                              children: [
                                YAxisProgressChart(
                                  yAxisValue: const ["S1", "S2", "S3", "S4"],
                                  progressValue: List.generate(
                                    4,
                                    (index) {
                                      double? percentValue;
                                      if (planProvider.percentPlan.weekly !=
                                              null &&
                                          planProvider
                                              .percentPlan.weekly!.isNotEmpty) {
                                        for (var element in planProvider
                                            .percentPlan.weekly!) {
                                          if (index ==
                                              (element.weekIndex! - 1)) {
                                            percentValue = (element.data!
                                                    .totalProgressPercentage! /
                                                100);
                                          } else {
                                            percentValue = null;
                                          }
                                        }
                                      }
                                      return percentValue;
                                    },
                                  ),
                                ),
                                totalStatisticsValue(word, textTheme),
                              ],
                            ),
                          ),
                        ),
                        TabItem(
                          text: word.mounthWord,
                          widget: SingleChildScrollView(
                            child: Column(
                              children: [
                                YAxisProgressChart(
                                  yAxisValue: months,
                                  progressValue: List.generate(
                                    months.length,
                                    (index) {
                                      double? percentValue;
                                      if (planProvider.percentPlan.month !=
                                              null &&
                                          planProvider
                                              .percentPlan.month!.isNotEmpty) {
                                        for (var element in planProvider
                                            .percentPlan.month!) {
                                          if (index ==
                                              (element.monthIndex! - 1)) {
                                            percentValue = (element.data!
                                                    .totalProgressPercentage! /
                                                100);
                                          } else {
                                            percentValue = null;
                                          }
                                        }
                                      }
                                      return percentValue;
                                    },
                                  ),
                                ),
                                totalStatisticsValue(word, textTheme),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget totalStatisticsValue(AppLocalizations word, TextTheme textTheme) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 25),
      child: Row(
        children: [
          Expanded(
            child: CustomCircularProgress(
              labelValue: "120",
              labelIndicator: "min",
              labelValueStyle: textTheme.titleMedium!.copyWith(
                color: ColorsPallete.orange60,
                fontWeight: FontWeight.bold,
              ),
              labelIndicatorStyle: textTheme.displayLarge!.copyWith(
                color: ColorsPallete.orange60,
              ),
              titleStyle: textTheme.displayLarge!.copyWith(
                color: ColorsPallete.blue80,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              radius: 50,
              lineWidth: 10,
              color: ColorsPallete.orange60,
              title: word.totalWeek,
              textPadding: const EdgeInsets.only(top: 8),
            ),
          ),
          Expanded(
            child: CustomCircularProgress(
              labelValue: "31",
              labelIndicator: "min",
              radius: 50,
              lineWidth: 10,
              labelValueStyle: textTheme.titleMedium!.copyWith(
                color: ColorsPallete.orange60,
                fontWeight: FontWeight.bold,
              ),
              labelIndicatorStyle: textTheme.displayLarge!.copyWith(
                color: ColorsPallete.orange60,
              ),
              titleStyle: textTheme.displayLarge!.copyWith(
                color: ColorsPallete.blue80,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              title: word.averagePerDays,
              color: ColorsPallete.orange60,
              textPadding: const EdgeInsets.only(top: 8),
            ),
          ),
          Expanded(
              child: Column(
            children: [
              Text(
                "22%",
                style: textTheme.titleMedium!.copyWith(
                  color: ColorsPallete.orange60,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                word.percentOfSector,
                textAlign: TextAlign.center,
                style: textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ColorsPallete.blue80,
                ),
              ),
            ],
          )),
        ],
      ),
    );
  }
}
