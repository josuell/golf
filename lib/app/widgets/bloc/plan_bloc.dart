import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:intl/intl.dart';

class PlanBloc extends StatefulWidget {
  final bool? showOnDeleting;
  final PlanDetailsModel details;
  final void Function()? onPlanPlayed;
  final void Function()? onDeleted;
  const PlanBloc({
    super.key,
    this.onPlanPlayed,
    this.showOnDeleting = false,
    required this.details,
    this.onDeleted,
  });

  @override
  State<PlanBloc> createState() => _PlanBlocState();
}

class _PlanBlocState extends State<PlanBloc> {
  bool? isSelected;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    DateTime now = DateTime.now();
    int differenceInDay = DateTime(
            widget.details.trainingHourly!.year,
            widget.details.trainingHourly!.month,
            widget.details.trainingHourly!.day)
        .difference(DateTime(now.year, now.month, now.day))
        .inDays;
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 16,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Visibility(
            visible: !widget.showOnDeleting!,
            child: Row(
              children: [
                IconButton(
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
                const SizedBox(
                  width: 5,
                ),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Container(
                  height: constraints.maxWidth,
                  width: constraints.maxWidth,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: CustomCachedImage(
                    imageUrl: widget.details.videoThumbnail!,
                    defaultImageErrorPath: AppImageAssets.golf,
                  ),
                );
              },
            ),
          ),
          const SizedBox(
            width: 16,
          ),
          Expanded(
            child: Container(
              constraints: const BoxConstraints(minHeight: 156),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${word.schedule} : ${DateFormat("HH'h'mm").format(widget.details.trainingHourly!)}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall!.copyWith(
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        "${word.sector} : ${widget.details.sector!}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall!.copyWith(
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        "${word.theme} : ${widget.details.theme}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall!.copyWith(
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        "${word.time} : ${widget.details.durationString!}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall!.copyWith(
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  Visibility(
                    visible: differenceInDay == 0,
                    child: SizedBox(
                      width: 132,
                      child: CustomButton(
                        backgroundColor: ColorsPallete.blue80,
                        radius: 25,
                        text: const Icon(
                          FontAwesomeIcons.play,
                          color: Colors.white,
                          size: 23,
                        ),
                        onPressed: () {
                          if (widget.onPlanPlayed != null) {
                            widget.onPlanPlayed!();
                          }
                        },
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
