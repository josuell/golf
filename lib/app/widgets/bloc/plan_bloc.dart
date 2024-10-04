import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_details_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/tag/successful_status_tag.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:intl/intl.dart';

class PlanBloc extends StatelessWidget {
  final bool? showOnDeleting;
  final PlanDetailsModel details;
  final void Function()? onPlanPlayed;
  final void Function()? onDeleted;
  final void Function(int differenceDay)? onTap;
  const PlanBloc({
    super.key,
    this.onPlanPlayed,
    this.showOnDeleting = false,
    required this.details,
    this.onDeleted,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    DateTime now = DateTime.now();
    int differenceDay = DateTime(
      details.trainingDateTime!.day,
      details.trainingDateTime!.month,
      details.trainingDateTime!.year,
    ).compareTo(DateTime(now.day, now.month, now.year));

    return InkWell(
      onTap: () {
        if (onTap != null) {
          onTap!(differenceDay);
        }
      },
      child: Container(
        decoration: BoxDecoration(
            color: ColorsPallete.white,
            borderRadius: BorderRadius.circular(10.0)),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 16,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Visibility(
              visible: showOnDeleting!,
              child: IconButton(
                onPressed: () {
                  if (onDeleted != null) {
                    onDeleted!();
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
                      imageUrl: details.videoThumbnail!,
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
                          "${word.schedule} : ${DateFormat("HH'h'mm").format(details.trainingDateTime!)}",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleSmall!.copyWith(
                            fontSize: 16,
                          ),
                        ),
                        Visibility(
                          visible: details.sector!.isNotEmpty,
                          child: Column(
                            children: [
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                "${word.sector} : ${details.sector!}",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleSmall!.copyWith(
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Text(
                          "${word.theme} : ${details.theme}",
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
                          "${word.time} : ${details.durationString!}",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleSmall!.copyWith(
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    Visibility(
                      visible: (differenceDay < 0 && details.hasBegan!) ||
                          (differenceDay == 0 &&
                              details.successfulStatus !=
                                  TrainingSuccessfulStatus.uncompleted),
                      child: SuccessfulStatusTag(
                        trainingSuccessfulStatus: details.successfulStatus!,
                      ),
                    ),
                    Visibility(
                      visible: differenceDay == 0 &&
                          (details.successfulStatus! ==
                              TrainingSuccessfulStatus.uncompleted),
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
                            if (onPlanPlayed != null) {
                              onPlanPlayed!();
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
      ),
    );
  }
}
