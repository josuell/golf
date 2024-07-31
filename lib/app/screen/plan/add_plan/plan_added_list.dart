import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/plan_added_card.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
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
                        return Column(
                          children: [
                            PlanAddedCard(
                              daytime: FormatStringUtils.formatDate(
                                planProvider.preCreatedPlanData[index].date
                                    .toString(),
                              ),
                              navigationType: 'PRACTICE',
                              sectorTitle: planProvider
                                  .preCreatedPlanData[index]
                                  .sectorPlanModel
                                  .title,
                              themeTitle: planProvider
                                  .preCreatedPlanData[index].theme!.title,
                              duration: planProvider
                                  .preCreatedPlanData[index].duration,
                              index: index,
                              planCreatedModel:
                                  planProvider.preCreatedPlanData[index],
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          )),
        );
      },
    );
  }
}
