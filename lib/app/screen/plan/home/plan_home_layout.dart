import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/add_plan_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/plan_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/training_plan_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class PlanHomeLayout extends StatefulWidget {
  const PlanHomeLayout({super.key});

  @override
  State<PlanHomeLayout> createState() => _PlanHomeLayoutState();
}

class _PlanHomeLayoutState extends State<PlanHomeLayout> {
  bool canBeSelected = false;
  Set<PlanDetailsModel> plansToDelete = {};

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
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
                          radius: 50,
                          text: Text(
                            word.deleteTrainings.toUpperCase(),
                            style: textTheme.displaySmall!.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              canBeSelected = !canBeSelected;
                            });
                          },
                          borderColor: Colors.transparent,
                          backgroundColor: ColorsPallete.red70,
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: CustomButton(
                          borderColor: ColorsPallete.red70,
                          backgroundColor: ColorsPallete.red70,
                          radius: 50,
                          text: Text(
                            word.deleteTraining.toUpperCase(),
                            style: textTheme.displaySmall!.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              canBeSelected = !canBeSelected;
                            });
                          },
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: CustomButton(
                          borderColor: ColorsPallete.red70,
                          backgroundColor: ColorsPallete.red70,
                          radius: 50,
                          text: Text(
                            word.deleteTraining.toUpperCase(),
                            style: textTheme.displaySmall!.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              canBeSelected = !canBeSelected;
                            });
                          },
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
                        onPressed: () {
                          deletePlansDialog(word);
                        },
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
                    itemCount: planProvider.trainingOfTheDay.length,
                    reverse: true,
                    itemBuilder: (context, index) {
                      final plan = planProvider.trainingOfTheDay[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(
                          vertical: 12,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              plan.trainingHourly!,
                              style: textTheme.displayMedium!.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            TrainingPlanBloc(
                              canBeSelected: canBeSelected,
                              title: "${plan.theme} - ${plan.sector}",
                              onSelected: (selected) {
                                if (selected) {
                                  plansToDelete.add(plan);
                                } else {
                                  plansToDelete.remove(plan);
                                }
                              },
                              content: PlanBloc(
                                details: plan,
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
        );
      },
    );
  }

  void deletePlansDialog(AppLocalizations word) {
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
              Provider.of<PlanProvider>(context, listen: false).deletePlans(
                plans: plansToDelete.toList(),
              );
            },
          ),
        );
      },
    );
  }
}
