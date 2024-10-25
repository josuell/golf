import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_dayweek_model.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/home/plan_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/dynamic_tab_nav.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/training_plan_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/training_tab_view_content.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class MyPlanScreen extends StatefulWidget {
  final DateTime start;
  final DateTime end;
  final bool? isFromDetails;
  final void Function()? onDeletePlans;
  const MyPlanScreen({
    super.key,
    required this.start,
    required this.end,
    this.isFromDetails = false,
    this.onDeletePlans,
  });

  @override
  State<MyPlanScreen> createState() => _MyPlanScreenState();
}

class _MyPlanScreenState extends State<MyPlanScreen> {
  bool showDeleting = false;
  Set<PlanDayWeekModel> plansToDelete = {};
  int _selectedTab = 0;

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

  List<Widget> tabContentList(AppLocalizations word, PlanDayWeekModel plan) {
    List<Widget> listWidget = [];
    if (plan.practiceList.isNotEmpty) {
      listWidget.add(TrainingTabViewContent(
        list: plan.practiceList,
        showDeleting: showDeleting,
        start: widget.start,
        end: widget.end,
        onCallback: (plan) {
          deletePlanDialog(word, plan);
        },
      ));
    }
    if (plan.parcoursList.isNotEmpty) {
      listWidget.add(TrainingTabViewContent(
        list: plan.parcoursList,
        showDeleting: showDeleting,
        start: widget.start,
        end: widget.end,
        onCallback: (plan) {
          deletePlanDialog(word, plan);
        },
      ));
    }
    if (plan.physicList.isNotEmpty) {
      listWidget.add(TrainingTabViewContent(
        list: plan.physicList,
        showDeleting: showDeleting,
        start: widget.start,
        end: widget.end,
        onCallback: (plan) {
          deletePlanDialog(word, plan);
        },
      ));
    }
    if (plan.othersList.isNotEmpty) {
      listWidget.add(TrainingTabViewContent(
        list: plan.othersList,
        showDeleting: showDeleting,
        start: widget.start,
        end: widget.end,
        onCallback: (plan) {
          deletePlanDialog(word, plan);
        },
      ));
    }
    return listWidget;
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
              DialogUtils.showMessageDialog(
                context,
                text: word.taskUnresolved,
                dialogType: DialogType.error,
                primaryButtonText: word.ok,
                autoCloseOnPrimaryButtonClicked: true,
              );
            }
          },
        );
        return LoaderWrapper(
          isLoading: planProvider.isLoading,
          child: Scaffold(
            appBar: AppBar(
              toolbarHeight: 0,
            ),
            body: SafeArea(
              child: Column(
                children: [
                  CustomAppBar(
                    title: word.myTrainingPlan,
                    autoPop: false,
                    onPressed: () {
                      pushReplacementWithNavBar(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PlanHomeScreen(),
                        ),
                      );
                    },
                  ),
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
                                          builder: (_) => AddPlanScreen(
                                            selectVideo: null,
                                            start: widget.start,
                                            end: widget.end,
                                          ),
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
                                    borderColor:
                                        planProvider.planDayWeekList.isEmpty
                                            ? ColorsPallete.gray40
                                            : ColorsPallete.red70,
                                    backgroundColor:
                                        planProvider.planDayWeekList.isEmpty
                                            ? ColorsPallete.gray40
                                            : ColorsPallete.red70,
                                    radius: 50,
                                    text: Text(
                                      word.deleteTraining.toUpperCase(),
                                      textAlign: TextAlign.center,
                                      style: textTheme.displaySmall!.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    onPressed: () {
                                      planProvider.planDayWeekList.isEmpty
                                          ? null
                                          : setState(() {
                                              showDeleting = true;
                                            });
                                    },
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
                              backgroundColor: ColorsPallete.gray20,
                            ),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Expanded(
                            child: Visibility(
                              visible: !planProvider.isLoading,
                              child: SingleChildScrollView(
                                child: planProvider.planDayWeekList.isNotEmpty
                                    ? ListView.builder(
                                        itemCount:
                                            planProvider.planDayWeekList.length,
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          final weekPlan = planProvider
                                              .planDayWeekList[index];
                                          final day =
                                              days[weekPlan.date.weekday - 1];
                                          return Container(
                                            margin: const EdgeInsets.symmetric(
                                              vertical: 12,
                                            ),
                                            child: TrainingPlanBloc(
                                              showDeleteing: showDeleting,
                                              title: day,
                                              content: DynamicTabNav(
                                                backgroundColor:
                                                    ColorsPallete.blue,
                                                showPractice: weekPlan
                                                    .practiceList.isNotEmpty,
                                                showParcours: weekPlan
                                                    .parcoursList.isNotEmpty,
                                                showPhysic: weekPlan
                                                    .physicList.isNotEmpty,
                                                showOthers: weekPlan
                                                    .othersList.isNotEmpty,
                                                tabBarViewContent:
                                                    tabContentList(
                                                        word, weekPlan),
                                                tabSelected: _selectedTab,
                                                onTap: (index) {
                                                  setState(() {
                                                    _selectedTab = index;
                                                  });
                                                },
                                              ),
                                            ),
                                          );
                                        },
                                      )
                                    : SizedBox(
                                        child: Column(
                                          children: [
                                            const SizedBox(
                                              height: 33.0,
                                            ),
                                            SvgPicture.asset(
                                                AppImageAssets.noData),
                                            Text(
                                              textAlign: TextAlign.center,
                                              word.emptyData,
                                              style: textTheme.titleSmall!
                                                  .copyWith(
                                                      color:
                                                          ColorsPallete.white),
                                            )
                                          ],
                                        ),
                                      ),
                              ),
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

  void deletePlanDialog(AppLocalizations word, PlanDetailsModel plan) {
    DialogUtils.showMessageDialog(
      context,
      text: word.deletePlansConfirmation + plan.navigation.toString(),
      dialogType: DialogType.info,
      primaryButtonColor: ColorsPallete.red70,
      secondaryButtonColor: ColorsPallete.gray30,
      tertiaryButtonColor: ColorsPallete.white,
      tertiaryTextColor: ColorsPallete.red70,
      tertiaryBorderColor: ColorsPallete.red70,
      primaryButtonText: word.thisEvent,
      tertiaryButtonText: !plan.isWeekly! ? "" : word.thisEventSeries,
      addCancelButton: true,
      autoCloseOnPrimaryButtonClicked: true,
      autoCloseOnTertiaryButtonClicked: true,
      autoCloseOnSencondButtonClicked: true,
      primaryButtonAction: (ctx) async {
        await Provider.of<PlanProvider>(context, listen: false)
            .deletePlans(plans: [plan], isWeekly: false);
        await Provider.of<PlanProvider>(context, listen: false)
            .getPlans(
          startDate: widget.start,
          endDate: widget.end,
        )
            .then((onValue) {
          setState(() {
            showDeleting = false;
          });
        });
      },
      tertiaryButtonAction: (ctx) async {
        await Provider.of<PlanProvider>(context, listen: false)
            .deletePlans(plans: [plan], isWeekly: true);
        Provider.of<PlanProvider>(context, listen: false)
            .getPlans(
          startDate: widget.start,
          endDate: widget.end,
        )
            .then((onValue) {
          setState(() {
            showDeleting = false;
          });
        });
      },
    );
  }

  void deletePlansWeekDialog(AppLocalizations word, PlanDayWeekModel weekPlan) {
    DialogUtils.showMessageDialog(
      context,
      text: word.deletePlansConfirmation,
      dialogType: DialogType.info,
      primaryButtonText: word.thisEvent,
      tertiaryButtonText: word.thisEventSeries,
      addCancelButton: true,
      autoCloseOnPrimaryButtonClicked: true,
      autoCloseOnTertiaryButtonClicked: true,
      primaryButtonAction: (ctx) async {
        Provider.of<PlanProvider>(context, listen: false)
            .deletePlansByWeekDay(weekPlan: weekPlan, isWeekly: false)
            .then((onValue) {
          setState(() {
            showDeleting = false;
          });
        });

        if (widget.onDeletePlans != null) {
          widget.onDeletePlans!();
        }
      },
      tertiaryButtonAction: (ctx) async {
        Provider.of<PlanProvider>(context, listen: false)
            .deletePlansByWeekDay(weekPlan: weekPlan, isWeekly: true)
            .then((onValue) {
          setState(() {
            showDeleting = false;
          });
        });

        if (widget.onDeletePlans != null) {
          widget.onDeletePlans!();
        }
      },
    );
  }
}
