import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/models/plan/add/plan_created_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/add_training_form.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/plan_tab_nav.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_details_preview.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:inside_golf_mobile/utils/video_utils.dart';

class PlanAddedCard extends StatefulWidget {
  final PlanCreatedModel planCreatedModel;
  final bool? isEditable;
  final void Function()? onEdit;
  final void Function()? onDelete;
  final UnderSubThemeModel? video;

  const PlanAddedCard({
    super.key,
    required this.planCreatedModel,
    this.isEditable = true,
    this.onEdit,
    this.onDelete,
    this.video,
  });

  @override
  State<PlanAddedCard> createState() => _PlanAddedCardState();
}

class _PlanAddedCardState extends State<PlanAddedCard> {
  bool isEditing = false;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    TextStyle textStyle = Theme.of(context).textTheme.labelMedium!.copyWith(
          color: ColorsPallete.blue80,
          fontWeight: FontWeight.bold,
        );

    AppLocalizations word = AppLocalizations.of(context)!;

    String getNavigationString() {
      switch (widget.planCreatedModel.navigation) {
        case PlanTrainingType.practice:
          return AppLocalizations.of(context)!.practice;
        case PlanTrainingType.parcours:
          return AppLocalizations.of(context)!.course;
        case PlanTrainingType.physics:
          return AppLocalizations.of(context)!.physical;
        case PlanTrainingType.other:
          return AppLocalizations.of(context)!.others;
        default:
          return AppLocalizations.of(context)!.practice;
      }
    }

    return isEditing
        ? Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                PlanTabNav(
                  onInitialized: (controller) {
                    controller.animateTo((widget.planCreatedModel.navigation.trainingIndex) - 1);
                  },
                  tabBarViewContent: [
                    AddTrainingForm(
                      video: widget.video,
                      navigationType: PlanTrainingType.practice,
                      planCreatedModel: widget.planCreatedModel.navigation == PlanTrainingType.practice ? widget.planCreatedModel : null,
                      onCallback: () {
                        setState(() {
                          isEditing = false;
                        });
                      },
                    ),
                    AddTrainingForm(
                      video: widget.video,
                      navigationType: PlanTrainingType.parcours,
                      planCreatedModel: widget.planCreatedModel.navigation == PlanTrainingType.parcours ? widget.planCreatedModel : null,
                      onCallback: () {
                        setState(() {
                          isEditing = false;
                        });
                      },
                    ),
                    AddTrainingForm(
                      video: widget.video,
                      navigationType: PlanTrainingType.physics,
                      planCreatedModel: widget.planCreatedModel.navigation == PlanTrainingType.physics ? widget.planCreatedModel : null,
                      onCallback: () {
                        setState(() {
                          isEditing = false;
                        });
                      },
                    ),
                    AddTrainingForm(
                      video: widget.video,
                      navigationType: PlanTrainingType.other,
                      planCreatedModel: widget.planCreatedModel.navigation == PlanTrainingType.other ? widget.planCreatedModel : null,
                      onCallback: () {
                        setState(() {
                          isEditing = false;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          )
        : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              decoration: BoxDecoration(
                color: ColorsPallete.blue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 19,
                  bottom: 19,
                  left: 16,
                  right: 8,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        widget.planCreatedModel.navigation.trainingIcon,
                        Text(
                          getNavigationString(),
                          style: textTheme.labelLarge!.copyWith(
                            color: ColorsPallete.blue80,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      width: 16,
                    ),
                    widget.planCreatedModel.video != null
                        ? SizedBox(
                            height: 90,
                            width: 90,
                            child: VideoDetailsPreview(
                              defaultImageUrl: widget.planCreatedModel.video!.videoThumbnail!,
                              isLocked: !widget.planCreatedModel.video!.isEnabled!,
                              playIconSize: 30,
                              onThumbnailClicked: () {
                                VideoUtils.displayVideo(
                                  context: context,
                                  videoUrl: widget.planCreatedModel.video!.videoUrl!,
                                  defaultImageUrl: widget.planCreatedModel.video!.videoThumbnail!,
                                  format: BetterPlayerVideoFormat.hls,
                                );
                              },
                            ),
                          )
                        : Container(),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: FormatStringUtils.formatDateToLong(
                                    widget.planCreatedModel.date!,
                                    Localizations.localeOf(context),
                                  ),
                                  style: textStyle,
                                ),
                                TextSpan(
                                  text: ' ${word.at} ${FormatStringUtils.formatTime(
                                    widget.planCreatedModel.date!,
                                  )}',
                                  style: textStyle,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Visibility(
                            visible: widget.planCreatedModel.sectorPlanModel!.sector != null,
                            child: Column(
                              children: [
                                Text(
                                  '${word.sector} : ${widget.planCreatedModel.sectorPlanModel!.sector}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: textStyle,
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${word.theme} : ${widget.planCreatedModel.theme!.title}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textStyle,
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Text(
                            '${word.time} : ${widget.planCreatedModel.duration!.duration}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textStyle,
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        IconButton(
                          onPressed: () {
                            if (widget.onEdit != null) {
                              widget.onEdit!();
                            }
                            setState(() {
                              isEditing = true;
                            });
                          },
                          icon: SvgPicture.asset(
                            height: 32,
                            AppIconAssets.editIcon,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        IconButton(
                          onPressed: () {
                            if (widget.onDelete != null) {
                              widget.onDelete!();
                            }
                          },
                          icon: SvgPicture.asset(
                            height: 32,
                            AppIconAssets.deleteIcon,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
  }
}
