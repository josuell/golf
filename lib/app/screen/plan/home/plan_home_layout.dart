import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/plan_details_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/plan_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/training_plan_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class PlanHomeLayout extends StatefulWidget {
  final DateTime start;
  final DateTime end;
  final DateTime? selectedDate;
  const PlanHomeLayout({
    super.key,
    required this.start,
    required this.end,
    this.selectedDate,
  });

  @override
  State<PlanHomeLayout> createState() => _PlanHomeLayoutState();
}

class _PlanHomeLayoutState extends State<PlanHomeLayout> {
  bool showDeleting = false;
  Set<PlanDetailsModel> plansToDelete = {};

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<PlanProvider>(
      builder: (context, planProvider, _) {
        Future.delayed(
          const Duration(seconds: 2),
          () {
            if (planProvider.hasError) {
              planProvider.resetError();
              DialogUtils.showMessageDialog(
                context,
                text: word.taskUnresolved,
                dialogType: DialogType.error,
                primaryButtonText: word.ok,
                primaryButtonColor: ColorsPallete.green60,
                autoCloseOnPrimaryButtonClicked: true,
              );
            }
          },
        );
        return LoaderWrapper(
          isLoading: planProvider.isLoading,
          child: Container(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 20, bottom: 0),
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
                            pushWithoutNavBar(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddPlanScreen(
                                  selectVideo: null,
                                  start: widget.start,
                                  end: widget.end,
                                  selectedDate: widget.selectedDate,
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
                          borderColor: planProvider.trainingOfTheDay.isEmpty ? ColorsPallete.gray40 : ColorsPallete.red70,
                          backgroundColor: planProvider.trainingOfTheDay.isEmpty ? ColorsPallete.gray40 : ColorsPallete.red70,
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
                            planProvider.trainingOfTheDay.isEmpty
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
                Visibility(
                  visible: !planProvider.isLoading,
                  child: planProvider.trainingOfTheDay.isNotEmpty
                      ? Expanded(
                          child: ListView.builder(
                            itemCount: planProvider.trainingOfTheDay.length,
                            itemBuilder: (context, index) {
                              final plan = planProvider.trainingOfTheDay[index];
                              final DateFormat dateFormat = DateFormat("HH'h'mm");
                              List<String> sector = [
                                trainingType(word, plan.trainingType!),
                              ];
                              sector.addAll({plan.sector!, plan.theme!});
                              return Container(
                                margin: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      dateFormat.format(plan.trainingDateTime!),
                                      style: textTheme.displayMedium!.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    TrainingPlanBloc(
                                      showDeleteing: showDeleting,
                                      title: sector.where((element) => element.isNotEmpty).join(" - "),
                                      content: PlanBloc(
                                        showOnDeleting: showDeleting,
                                        details: plan,
                                        onDeleted: () {
                                          deletePlanDialog(word, plan);
                                        },
                                        onTap: (differenceDay) {
                                          planProvider.selectTrainingToDo(
                                            fromDay: true,
                                            planToPlay: plan,
                                            planIndex: index,
                                          );
                                          pushWithoutNavBar(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => PlanDetailsScreen(
                                                differenceDay: differenceDay,
                                                start: widget.start,
                                                end: widget.end,
                                                selectedDate: DateTime.now(),
                                              ),
                                            ),
                                          );
                                        },
                                        onPlanPlayed: () {
                                          planProvider.selectTrainingToDo(
                                            fromDay: true,
                                            planToPlay: plan,
                                            planIndex: index,
                                          );
                                          pushWithoutNavBar(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => PlanDetailsScreen(
                                                differenceDay: 0,
                                                start: widget.start,
                                                end: widget.end,
                                                selectedDate: DateTime.now(),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    )
                                  ],
                                ),
                              );
                            },
                          ),
                        )
                      : SizedBox(
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 33.0,
                              ),
                              SvgPicture.asset(AppImageAssets.noData),
                              Text(
                                textAlign: TextAlign.center,
                                word.emptyData,
                                style: textTheme.titleSmall!.copyWith(color: ColorsPallete.white),
                              )
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String trainingType(AppLocalizations word, PlanTrainingType trainingType) {
    switch (trainingType) {
      case PlanTrainingType.practice:
        return word.practice;
      case PlanTrainingType.parcours:
        return word.course;
      case PlanTrainingType.physics:
        return word.physical;
      case PlanTrainingType.other:
        return word.mental;
      default:
        return word.practice;
    }
  }

  void deletePlanDialog(AppLocalizations word, PlanDetailsModel plan) {
    DialogUtils.showMessageDialog(
      context,
      text: "${word.deletePlansConfirmation}\"${plan.navigation}\"",
      dialogType: DialogType.info,
      primaryButtonColor: ColorsPallete.red70,
      secondaryButtonColor: ColorsPallete.gray30,
      tertiaryButtonColor: ColorsPallete.white,
      tertiaryTextColor: ColorsPallete.red70,
      tertiaryBorderColor: ColorsPallete.red70,
      primaryButtonText: !plan.isWeekly! ? word.yes : word.thisEvent,
      tertiaryButtonText: !plan.isWeekly! ? "" : word.thisEventSeries,
      addCancelButton: true,
      autoCloseOnPrimaryButtonClicked: true,
      autoCloseOnTertiaryButtonClicked: true,
      primaryButtonAction: (ctx) async {
        Provider.of<PlanProvider>(context, listen: false).deletePlans(plans: [plan], isWeekly: false).then((onValue) {
          setState(() {
            showDeleting = false;
          });
        });
      },
      tertiaryButtonAction: (ctx) async {
        Provider.of<PlanProvider>(context, listen: false).deletePlans(plans: [plan], isWeekly: true).then((onValue) {
          setState(() {
            showDeleting = false;
          });
        });
      },
    );
  }
}
