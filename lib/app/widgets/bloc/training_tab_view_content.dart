import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/plan_details_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/plan_bloc.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class TrainingTabViewContent extends StatefulWidget {
  final List<PlanDetailsModel> list;
  final bool? showDeleting;
  final void Function(PlanDetailsModel plan)? onCallback;
  final DateTime start;
  final DateTime end;
  const TrainingTabViewContent({
    super.key,
    required this.list,
    this.showDeleting = false,
    this.onCallback,
    required this.start,
    required this.end,
  });

  @override
  State<TrainingTabViewContent> createState() => _TrainingTabViewContentState();
}

class _TrainingTabViewContentState extends State<TrainingTabViewContent> {
  @override
  Widget build(BuildContext context) {
    final planProvider = Provider.of<PlanProvider>(context, listen: false);

    return Column(
      children: List.generate(
        widget.list.length,
        (index) {
          final plan = widget.list[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 2),
            child: PlanBloc(
              details: plan,
              showOnDeleting: widget.showDeleting,
              onDeleted: () {
                if (widget.onCallback != null) {
                  widget.onCallback!(plan);
                }
              },
              onTap: (differenceDay) {
                planProvider.selectTrainingToDo(
                  fromDay: false,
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
                  fromDay: false,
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
          );
        },
      ),
    );
  }
}
