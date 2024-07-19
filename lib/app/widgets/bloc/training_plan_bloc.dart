import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/collapsible_bloc.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TrainingPlanBloc extends StatefulWidget {
  final bool? canBeSelected;
  final Widget content;
  final String title;
  final void Function(bool selected)? onSelected;
  const TrainingPlanBloc({
    super.key,
    required this.content,
    this.canBeSelected = false,
    this.onSelected,
    required this.title,
  });

  @override
  State<TrainingPlanBloc> createState() => _TrainingPlanBlocState();
}

class _TrainingPlanBlocState extends State<TrainingPlanBloc> {
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
        color: ColorsPallete.blue,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: CollapsibleBloc(
        heading: Row(
          children: [
            Visibility(
              visible: widget.canBeSelected!,
              child: Checkbox(
                value: isSelected,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                fillColor: MaterialStateProperty.resolveWith((states) {
                  if (!states.contains(MaterialState.selected)) {
                    return Colors.white;
                  }
                  return null;
                }),
                side: const BorderSide(
                  color: Colors.transparent,
                  width: 0,
                ),
                checkColor: Colors.white,
                activeColor: ColorsPallete.green60,
                onChanged: (selected) {
                  setState(() {
                    isSelected = !isSelected;
                  });
                  if (widget.onSelected != null) {
                    widget.onSelected!(isSelected);
                  }
                },
              ),
            ),
            Text(
              widget.title,
              style: textTheme.titleSmall!.copyWith(
                fontSize: 16,
              ),
            ),
          ],
        ),
        content: widget.content,
      ),
    );
  }
}
