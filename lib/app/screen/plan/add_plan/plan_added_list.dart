import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/plan_added_card.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:provider/provider.dart';

class PlanAddedList extends StatefulWidget {
  const PlanAddedList({super.key});

  @override
  State<PlanAddedList> createState() => _PlanAddedListState();
}

class _PlanAddedListState extends State<PlanAddedList> {
  @override
  Widget build(BuildContext context) {
    // var provider = Provider.of<PlanProvider>(context, listen: false);

    return Consumer<PlanProvider>(
      builder: (context, planProvider, child) {
        return Scaffold(
          body: SafeArea(
              child: Stack(
            children: [
              Column(
                children: [
                  CustomAppBar(title: "Ajouter entrainement(s)"),
                  Expanded(
                    child: ListView.builder(
                      itemCount: 1,
                      itemBuilder: (context, index) {
                        return const PlanAddedCard(
                          navigationType: 'PRACTICE',
                        );
                      },
                    ),
                  ),
                ],
              )
            ],
          )),
        );
      },
    );
  }
}
