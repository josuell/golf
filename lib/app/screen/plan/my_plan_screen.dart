import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_dayweek_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/add_plan_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/plan_details_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/dynamic_tab_nav.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/tabbar_view_content_model.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/plan_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/training_plan_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/training_tab_view_content.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class MyPlanScreen extends StatefulWidget {
  final DateTime start;
  final DateTime end;
  final void Function()? onDeletePlans;
  const MyPlanScreen({
    super.key,
    required this.start,
    required this.end,
    this.onDeletePlans,
  });

  @override
  State<MyPlanScreen> createState() => _MyPlanScreenState();
}

class _MyPlanScreenState extends State<MyPlanScreen> {
  bool showDeleting = false;
  Set<PlanDayWeekModel> plansToDelete = {};

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      Provider.of<PlanProvider>(context, listen: false).getPlans(
        startDate: widget.start,
        endDate: widget.end,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    final List<String> days = word.days.split(".");
    return Consumer<PlanProvider>(
      builder: (context, planProvider, _) {
        SchedulerBinding.instance.addPostFrameCallback(
          (_) {
            if (planProvider.hasError) {
              planProvider.resetError();
              showDialog(
                context: context,
                builder: (_) => MessageDialog(
                  text: word.taskUnresolved,
                  dialogType: DialogType.error,
                  primaryButtonText: word.ok,
                  primaryButtonColor: ColorsPallete.green60,
                  autoCloseOnPrimaryButtonClicked: true,
                ),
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
                  CustomAppBar(title: word.myTrainingPlan),
                  const SizedBox(
                    height: 17,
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
                            visible: !showDeleting,
                            child: Row(
                              children: [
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
                                      pushWithNavBar(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => const AddPlanScreen(),
                                        ),
                                      );
                                    },
                                    backgroundColor: ColorsPallete.green60,
                                    radius: 25,
                                  ),
                                ),
                                const SizedBox(
                                  width: 16,
                                ),
                                Expanded(
                                  child: CustomButton(
                                    text: Text(
                                      word.deleteTrainings.toUpperCase(),
                                      textAlign: TextAlign.center,
                                      style: textTheme.displaySmall!.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        showDeleting = true;
                                      });
                                    },
                                    backgroundColor: ColorsPallete.red70,
                                    radius: 25,
                                    borderColor: Colors.transparent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Visibility(
                            visible: showDeleting,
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
                                  showDeleting = false;
                                });
                              },
                              backgroundColor: ColorsPallete.grey20,
                            ),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Expanded(
                            child: ListView.builder(
                              itemCount: planProvider.plans.length,
                              itemBuilder: (context, index) {
                                final plan = planProvider.plans[index];
                                final day = days[plan.date.weekday - 1];
                                return Container(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  child: TrainingPlanBloc(
                                    showDeleteing: showDeleting,
                                    onDeleted: () {
                                      deletePlansWeekDialog(word, plan);
                                    },
                                    title: day,
                                    content: DynamicTabNav(
                                      backgroundColor: ColorsPallete.blue,
                                      tabBarViewContent: [
                                        TabbarViewContentModel(
                                          isVisible:
                                              plan.practiceList.isNotEmpty,
                                          title: word.practice,
                                          child: TrainingTabViewContent(
                                            list: plan.practiceList,
                                            showDeleting: showDeleting,
                                          ),
                                        ),
                                        TabbarViewContentModel(
                                          isVisible:
                                              plan.parcoursList.isNotEmpty,
                                          title: word.physical,
                                          child: TrainingTabViewContent(
                                            list: plan.parcoursList,
                                            showDeleting: showDeleting,
                                          ),
                                        ),
                                        TabbarViewContentModel(
                                          isVisible: plan.physicList.isNotEmpty,
                                          title: word.course,
                                          child: TrainingTabViewContent(
                                            list: plan.physicList,
                                            showDeleting: showDeleting,
                                          ),
                                        ),
                                        planListWidget(
                                          plan.othersList,
                                          word.others,
                                          planProvider,
                                        ),
                                        TabbarViewContentModel(
                                          isVisible: plan.othersList.isNotEmpty,
                                          title: word.others,
                                          child: TrainingTabViewContent(
                                            list: plan.othersList,
                                            showDeleting: showDeleting,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          )
                        ],
                      ),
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

  TabbarViewContentModel planListWidget(
    List<PlanDetailsModel> list,
    String title,
    PlanProvider planProvider,
  ) {
    return TabbarViewContentModel(
      isVisible: list.isNotEmpty,
      child: Column(
        children: List.generate(
          list.length,
          (index) {
            final plan = list[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 2),
              child: PlanBloc(
                details: plan,
                showOnDeleting: showDeleting,
                onDeleted: () {},
                onPlanPlayed: () {
                  planProvider.selectTrainingToDo(
                    fromDay: false,
                    planToPlay: plan,
                  );
                  pushScreenWithNavBar(
                    context,
                    const PlanDetailsScreen(),
                  );
                },
              ),
            );
          },
        ),
      ),
      title: title,
    );
  }

  void deletePlanDialog(AppLocalizations word, PlanDetailsModel plan) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
          child: MessageDialog(
            text: word.deletePlansConfirmation,
            dialogType: DialogType.info,
            primaryButtonText: word.no,
            secondaryButtonText: word.yes,
            autoCloseOnSencondButtonClicked: true,
            autoCloseOnPrimaryButtonClicked: true,
            secondaryButtonAction: () async {
              await Provider.of<PlanProvider>(context, listen: false)
                  .deletePlans(
                plans: [plan],
              );

              if (widget.onDeletePlans != null) {
                widget.onDeletePlans!();
              }
            },
          ),
        );
      },
    );
  }

  void deletePlansWeekDialog(AppLocalizations word, PlanDayWeekModel weekPlan) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
          child: MessageDialog(
            text: word.deletePlansConfirmation,
            dialogType: DialogType.info,
            primaryButtonText: word.no,
            secondaryButtonText: word.yes,
            autoCloseOnSencondButtonClicked: true,
            autoCloseOnPrimaryButtonClicked: true,
            secondaryButtonAction: () async {
              await Provider.of<PlanProvider>(context, listen: false)
                  .deletePlansByWeekDay(
                weekPlan: weekPlan,
              );

              if (widget.onDeletePlans != null) {
                widget.onDeletePlans!();
              }
            },
          ),
        );
      },
    );
  }
}
