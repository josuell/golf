import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/plan_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/training_plan_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class MyPlanScreen extends StatefulWidget {
  const MyPlanScreen({super.key});

  @override
  State<MyPlanScreen> createState() => _MyPlanScreenState();
}

class _MyPlanScreenState extends State<MyPlanScreen> {
  bool canBeSelected = false;
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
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
                              onPressed: () {},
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
                            child: TrainingPlanBloc(
                              canBeSelected: canBeSelected,
                              content: const PlanBloc(),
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
    );
  }
}
