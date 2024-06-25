import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/collapsible_bloc.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TrainingPlanBloc extends StatelessWidget {
  final Widget content;
  const TrainingPlanBloc({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
          color: ColorsPallete.blue, borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.all(16),
      child: CollapsibleBloc(
        heading: Text(
          "Practice - Putting",
          style: textTheme.titleSmall!.copyWith(
            fontSize: 16,
          ),
        ),
        content: content,
      ),
    );
  }
}
