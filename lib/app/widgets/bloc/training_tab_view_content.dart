import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/plan_details_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/plan_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class TrainingTabViewContent extends StatelessWidget {
  final List<PlanDetailsModel> list;
  final bool showDeleting;
  const TrainingTabViewContent(
      {super.key, required this.list, required this.showDeleting});

  @override
  Widget build(BuildContext context) {
    final planProvider = Provider.of<PlanProvider>(context, listen: false);
    return Column(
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
    );
  }
}
