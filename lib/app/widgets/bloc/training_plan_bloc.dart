import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/collapsible_bloc.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TrainingPlanBloc extends StatefulWidget {
  final bool? showDeleteing;
  final Widget content;
  final String title;
  final void Function()? onDeleted;
  const TrainingPlanBloc({
    super.key,
    required this.content,
    this.showDeleteing = false,
    this.onDeleted,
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
              visible: false,
              child: IconButton(
                onPressed: () {
                  if (widget.onDeleted != null) {
                    widget.onDeleted!();
                  }
                },
                iconSize: 30,
                icon: const Icon(
                  FontAwesomeIcons.circleMinus,
                  color: ColorsPallete.red70,
                ),
              ),
            ),
            Expanded(
              child: Text(
                widget.title.toUpperCase(),
                maxLines: 1,
                style: textTheme.titleSmall!.copyWith(
                  fontSize: 16,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        content: widget.content,
      ),
    );
  }
}
