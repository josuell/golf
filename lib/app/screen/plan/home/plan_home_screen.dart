import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/screen/plan/home/plan_home_layout.dart';
import 'package:inside_golf_mobile/app/screen/plan/my_plan_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/percent_plan_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_bottom_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/calendar/inline_calendar.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/date_time_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class PlanHomeScreen extends StatefulWidget {
  const PlanHomeScreen({super.key});

  @override
  State<PlanHomeScreen> createState() => _PlanHomeScreenState();
}

class _PlanHomeScreenState extends State<PlanHomeScreen> {
  DateTime selectedDate = DateTime.now();
  DateTime startWeek = DateTime.now();
  DateTime endWeek = DateTime.now();
  bool canBeSelected = false;
  Map<int?, List<bool>> selectedList = {};

  @override
  void initState() {
    super.initState();
    final (start, end) = DateTimeUtils.weekCorners();
    startWeek = start;
    endWeek = end;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _getTrainingOfTheDay();
    });
  }

  _getTrainingOfTheDay() {
    Provider.of<PlanProvider>(context, listen: false).getTrainingsOfTheDay(date: selectedDate);
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                InlineCalendar(
                  selectedDate: selectedDate,
                  onSelectedDate: (DateTime date, DateTime start, DateTime end) {
                    setState(() {
                      selectedDate = date;
                      startWeek = startWeek;
                      endWeek = end;
                      _getTrainingOfTheDay();
                    });
                  },
                ),
                Expanded(
                  child: PlanHomeLayout(
                    start: startWeek,
                    end: endWeek,
                    selectedDate: selectedDate,
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: ExpandedBottomBar(
              iconColor: ColorsPallete.blue80,
              iconSize: 23,
              child: Column(
                children: [
                  CustomTextButton(
                    text: word.myTrainingPlan,
                    onPressed: () {
                      pushScreenWithNavBar(
                        context,
                        MyPlanScreen(
                          start: startWeek,
                          end: endWeek,
                          onDeletePlans: () {
                            _getTrainingOfTheDay();
                          },
                        ),
                      );
                    },
                    backgroundColor: ColorsPallete.blue80,
                    foregroundColor: Colors.white,
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  CustomTextButton(
                    text: word.trainigPercent,
                    onPressed: () {
                      pushWithNavBar(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PercentPlanScreen(
                            startWeek: startWeek,
                            endWeek: endWeek,
                          ),
                        ),
                      );
                    },
                    backgroundColor: ColorsPallete.green60,
                    foregroundColor: Colors.white,
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
