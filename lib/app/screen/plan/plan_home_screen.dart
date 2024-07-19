import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/add_plan_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/my_plan_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/percent_plan_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_bottom_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/plan_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/training_plan_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/calendar/custom_inline_calendar.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class PlanHomeScreen extends StatefulWidget {
  const PlanHomeScreen({super.key});

  @override
  State<PlanHomeScreen> createState() => _PlanHomeScreenState();
}

class _PlanHomeScreenState extends State<PlanHomeScreen> {
  DateTime selectedDate = DateTime.now();
  bool canBeSelected = false;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  CustomInlineCalendar(
                    onSelectedDate: (date) {
                      setState(() {
                        selectedDate = date;
                      });
                    },
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 20,
                      ),
                      color: ColorsPallete.blue80,
                      child: Column(
                        children: [
                          Visibility(
                            visible: !canBeSelected,
                            child: Row(
                              children: [
                                Expanded(
                                  child: CustomButton(
                                    text: Text(
                                      word.select.toUpperCase(),
                                      style: textTheme.displaySmall!.copyWith(
                                        color: ColorsPallete.blue80,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        canBeSelected = !canBeSelected;
                                      });
                                    },
                                    backgroundColor: Colors.white,
                                  ),
                                ),
                                const SizedBox(
                                  width: 16,
                                ),
                                Expanded(
                                  child: CustomButton(
                                    text: Text(
                                      word.addTraining.toUpperCase(),
                                      style: textTheme.displaySmall!.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    borderColor: Colors.transparent,
                                    onPressed: () {
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const AddPlanScreen()));
                                    },
                                    backgroundColor: ColorsPallete.green60,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Visibility(
                            visible: canBeSelected,
                            child: Row(
                              children: [
                                Expanded(
                                  child: CustomButton(
                                    text: Text(
                                      word.cancel.toUpperCase(),
                                      style: textTheme.displaySmall!.copyWith(
                                        color: ColorsPallete.blue80,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        canBeSelected = !canBeSelected;
                                      });
                                    },
                                    backgroundColor: ColorsPallete.grey20,
                                  ),
                                ),
                                const SizedBox(
                                  width: 16,
                                ),
                                IconButton(
                                  onPressed: () {},
                                  icon: const Icon(
                                    FontAwesomeIcons.trashCan,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                  style: IconButton.styleFrom(
                                    backgroundColor: ColorsPallete.red70,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Expanded(
                            child: ListView.builder(
                              itemCount: 3,
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "9h30",
                                        style:
                                            textTheme.displayMedium!.copyWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      TrainingPlanBloc(
                                        canBeSelected: canBeSelected,
                                        title: "Practice",
                                        content: PlanBloc(
                                          canBeSelected: canBeSelected,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            ExpandedBottomBar(
              iconSize: 25,
              iconColor: ColorsPallete.blue70,
              child: Column(
                children: [
                  CustomTextButton(
                    text: word.myTrainingPlan,
                    onPressed: () {
                      pushScreenWithNavBar(
                        context,
                        const MyPlanScreen(),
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
                          builder: (_) => const PercentPlanScreen(),
                        ),
                      );
                    },
                    backgroundColor: ColorsPallete.green60,
                    foregroundColor: Colors.white,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
