import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/models/training/program/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/training_sheet.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/duration_text.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_details_preview.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:inside_golf_mobile/utils/video_utils.dart';
import 'package:provider/provider.dart';

class StepPlanVideo extends StatelessWidget {
  final StepPlanModel stepPlan;
  final bool? isEnabled;
  final void Function()? onCompleted;
  const StepPlanVideo({
    super.key,
    required this.stepPlan,
    this.isEnabled = false,
    this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Consumer2<HelperProvider, ProgramProvider>(
        builder: (context, provider, child, programProvider) {
      return SizedBox(
        height: 104,
        child: Row(
          children: [
            SizedBox(
              width: 104,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: VideoDetailsPreview(
                  defaultImageUrl: stepPlan.video.thumbnail!,
                  isLocked: !isEnabled!,
                  lockIconSize: 25,
                  onThumbnailClicked: () {
                    VideoUtils.displayVideo(
                      context: context,
                      videoId: FormatStringUtils.parseVimeoUrlToID(
                        stepPlan.video.videoUrl!,
                      ),
                      defaultImageUrl: stepPlan.video.thumbnail!,
                      videoModel: stepPlan.video,
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stepPlan.name,
                      style: textTheme.displayMedium!
                          .copyWith(fontWeight: FontWeight.bold),
                      overflow: TextOverflow.clip,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      children: [
                        Row(
                          children: [
                            IgnorePointer(
                              child: SizedBox(
                                height: 10,
                                width: 15,
                                child: Transform.scale(
                                  scale: 0.9,
                                  child: Checkbox(
                                      side: const BorderSide(
                                          color: ColorsPallete.grey60, width: 1),
                                      value: stepPlan.video.isViewed,
                                      activeColor: ColorsPallete.green60,
                                      onChanged: (value) async {
                                        //here
                                      }),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              word.view,
                              style: textTheme.displayMedium,
                            ),
                          ],
                        ),
                        // const SizedBox(
                        //   width: 30,
                        // ),
                        InkWell(
                          onTap: onCompleted,
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 30,vertical: 0),
                            child: Row(
                              
                              children: [
                                SizedBox(
                                  height: 10,
                                  width: 15,
                                  child: Transform.scale(
                                    scale: 0.9,
                                    child: Checkbox(
                                        side: const BorderSide(
                                            color: ColorsPallete.grey60, width: 1),
                                        value: stepPlan.video.isCompleted,
                                        activeColor: ColorsPallete.green60,
                                        onChanged: (value) async {}),
                                  ),
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  word.acquired,
                                  style: textTheme.displayMedium,
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              AppIconAssets.browserIcon,
                              height: 15,
                              fit: BoxFit.cover,
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            DurationText(
                              duration: stepPlan.video.duration!,
                            )
                          ],
                        ),
                        Visibility(
                          visible: stepPlan.form!.isNotEmpty,
                          child: InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    backgroundColor: ColorsPallete.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    contentPadding: EdgeInsets.zero,
                                    insetPadding:
                                        const EdgeInsets.symmetric(vertical: 10,horizontal: 0),
                                    content:
                                        TrainingSheet(stepPlanId: stepPlan.id),
                                  );
                                },
                              );
                            },
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  AppIconAssets.eyeIconSVG,
                                  height: 15,
                                  fit: BoxFit.cover,
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  word.form,
                                  style: textTheme.displayMedium,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 15.25,
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconTextButton(
                            padding: EdgeInsets.zero,
                            backgroundColor: Colors.transparent,
                            foregroundColor: ColorsPallete.blue80,
                            iconSpacer: 5,
                            text: word.addToMyPlan,
                            onPressed: () {},
                            isRounded: false,
                            isWidthExpanded: false,
                            isUpperCase: false,
                            isExpanded: false,
                            textAlign: TextAlign.start,
                            alignment: MainAxisAlignment.start,
                            overflow: TextOverflow.clip,
                            fontWeight: FontWeight.normal,
                            textStyle: textTheme.displaySmall!.copyWith(
                              fontSize: 12.8,
                            ),
                            icon: SvgPicture.asset(
                              AppIconAssets.calreal,
                              fit: BoxFit.none,
                            ),
                          ),
                          IconTextButton(
                            padding: EdgeInsets.zero,
                            backgroundColor: Colors.transparent,
                            foregroundColor: ColorsPallete.blue80,
                            iconSpacer: 5,
                            text: word.favorite,
                            onPressed: () {},
                            isRounded: false,
                            isWidthExpanded: false,
                            isUpperCase: false,
                            isExpanded: false,
                            textAlign: TextAlign.start,
                            alignment: MainAxisAlignment.start,
                            overflow: TextOverflow.clip,
                            fontWeight: FontWeight.normal,
                            textStyle: textTheme.displaySmall!.copyWith(
                              fontSize: 12.8,
                            ),
                            icon: SvgPicture.asset(
                              AppIconAssets.starIcon2,
                              fit: BoxFit.none,
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      );
    });
  }
}
