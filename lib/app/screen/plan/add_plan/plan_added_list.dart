import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/plan_added_card.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:provider/provider.dart';

class PlanAddedList extends StatefulWidget {
  const PlanAddedList({super.key});

  @override
  State<PlanAddedList> createState() => _PlanAddedListState();
}

class _PlanAddedListState extends State<PlanAddedList> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Consumer<PlanProvider>(
      builder: (context, planProvider, child) {
        return Scaffold(
          body: SafeArea(
              child: Stack(
            children: [
              Column(
                children: [
                  const CustomAppBar(title: "Ajouter entrainement(s)"),
                  Expanded(
                    child: ListView.builder(
                      itemCount: planProvider.preCreatedPlanData.length,
                      itemBuilder: (context, index) {
                        print(
                            "date : ${planProvider.preCreatedPlanData[index].date}");
                        return PlanAddedCard(
                          daytime: FormatStringUtils.formatDate(
                              planProvider.preCreatedPlanData[index].date),
                          navigationType: 'PRACTICE',
                          sectorTitle:
                              planProvider.preCreatedPlanData[index].sector,
                          themeTitle:
                              planProvider.preCreatedPlanData[index].theme,
                              duration: planProvider.preCreatedPlanData[index].duration,
                          index: index,
                        );
                      },
                    ),
                  ),
                ],
              ),
              Positioned(
                      bottom: 6,
                      left: 15,
                      right: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 24),
                        decoration: BoxDecoration(
                            color: ColorsPallete.white,
                            borderRadius: BorderRadius.circular(8)),
                        child: CustomButton(
                            backgroundColor: ColorsPallete.green60,
                            borderColor: ColorsPallete.green60,
                            text: Text(
                              "VALIDER MON PLANNING",
                              style: textTheme.labelLarge!.copyWith(
                                  color: ColorsPallete.white,
                                  fontWeight: FontWeight.w700),
                            ),
                            onPressed: () {
                              planProvider.createPlan();
                            }),
                      ))
            ],
            
          )),
        );
      },
    );
  }
}
