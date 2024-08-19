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

class StepPlanVideo extends StatefulWidget {
  final StepPlanModel stepPlan;
  final bool? isEnabled;
  const StepPlanVideo({
    super.key,
    required this.stepPlan,
    this.isEnabled = false,
  });

  @override
  State<StepPlanVideo> createState() => _StepPlanVideoState();
}

class _StepPlanVideoState extends State<StepPlanVideo> {
  bool checkboxValue = false;
  bool isCompleted = false;

  @override
  void initState() {
    super.initState();
    isCompleted = widget.stepPlan.video.isCompleted;
  }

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
              height: 104,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: VideoDetailsPreview(
                  defaultImageUrl: widget.stepPlan.video.thumbnail!,
                  isLocked: !widget.isEnabled!,
                  lockIconSize: 25,
                  onThumbnailClicked: () {
                    VideoUtils.displayVideo(
                      context: context,
                      videoId: FormatStringUtils.parseVimeoUrlToID(
                        widget.stepPlan.video.videoUrl!,
                      ),
                      defaultImageUrl: widget.stepPlan.video.thumbnail!,
                      videoModel: widget.stepPlan.video,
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.stepPlan.name,
                      style: textTheme.displayMedium!
                          .copyWith(fontWeight: FontWeight.bold),
                      overflow: TextOverflow.clip,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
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
                                              value: widget
                                                  .stepPlan.video.isViewed,
                                              activeColor:
                                                  ColorsPallete.green60,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              side: const BorderSide(
                                                color: ColorsPallete.grey60,
                                                width: 1,
                                              ),
                                              onChanged: (value) async {},
                                            ),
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
                                  const SizedBox(
                                    width: 30,
                                  ),
                                  InkWell(
                                    onTap: () async {
                                      await Provider.of<ProgramProvider>(
                                              context,
                                              listen: false)
                                          .changeVideAcquiredValue(
                                        video: widget.stepPlan.video,
                                      )
                                          .then((value) {
                                        setState(() {
                                          isCompleted = !isCompleted;
                                        });
                                      });
                                    },
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          height: 0,
                                          width: 15,
                                          child: Transform.scale(
                                            scale: 0.9,
                                            child: Checkbox(
                                              value: isCompleted,
                                              activeColor:
                                                  ColorsPallete.green60,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              side: const BorderSide(
                                                color: ColorsPallete.grey60,
                                                width: 1,
                                              ),
                                              onChanged: (value) async {},
                                            ),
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
                                ],
                              ),
                              const SizedBox(
                                height: 10,
                              ),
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
                                  Expanded(
                                    child: DurationText(
                                      duration: widget.stepPlan.video.duration!,
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                        Visibility(
                          visible: widget.stepPlan.form!.isNotEmpty,
                          child: SizedBox(
                            width: 65,
                            child: IconTextButton(
                              backgroundColor: Colors.transparent,
                              foregroundColor: ColorsPallete.blue80,
                              iconHeight: 15,
                              icon: SvgPicture.asset(
                                AppIconAssets.eyeIconSVG,
                                fit: BoxFit.cover,
                              ),
                              isUpperCase: false,
                              isExpanded: false,
                              textAlign: TextAlign.start,
                              alignment: MainAxisAlignment.start,
                              fontWeight: FontWeight.normal,
                              text: word.form,
                              overflow: TextOverflow.clip,
                              textStyle: textTheme.displaySmall!.copyWith(
                                fontSize: 12.8,
                              ),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      contentPadding: EdgeInsets.zero,
                                      insetPadding: const EdgeInsets.symmetric(
                                        horizontal: 0,
                                        vertical: 10,
                                      ),
                                      content: TrainingSheet(
                                        stepPlanId: widget.stepPlan.id,
                                      ),
                                    );
                                  },
                                );
                              },
                              padding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: IconTextButton(
                              backgroundColor: Colors.transparent,
                              foregroundColor: ColorsPallete.blue80,
                              icon: SvgPicture.asset(
                                AppIconAssets.calendarIcon2,
                                height: 30,
                                fit: BoxFit.cover,
                              ),
                              isRounded: false,
                              isWidthExpanded: false,
                              isUpperCase: false,
                              isExpanded: false,
                              textAlign: TextAlign.start,
                              alignment: MainAxisAlignment.start,
                              text: word.addToMyPlan,
                              overflow: TextOverflow.clip,
                              fontWeight: FontWeight.normal,
                              textStyle: textTheme.displaySmall!.copyWith(
                                fontSize: 12.8,
                              ),
                              onPressed: () {},
                              padding: EdgeInsets.zero,
                            ),
                          ),
                          IconTextButton(
                            width: 60,
                            backgroundColor: Colors.transparent,
                            foregroundColor: ColorsPallete.grey60,
                            iconHeight: 12,
                            isRounded: false,
                            icon: SvgPicture.asset(
                              AppIconAssets.starIcon2,
                              fit: BoxFit.cover,
                            ),
                            isUpperCase: false,
                            isExpanded: false,
                            textAlign: TextAlign.start,
                            alignment: MainAxisAlignment.start,
                            text: word.favorite,
                            fontWeight: FontWeight.normal,
                            textStyle: textTheme.displaySmall!.copyWith(
                              fontSize: 12.8,
                            ),
                            onPressed: () {},
                            padding: EdgeInsets.zero,
                          ),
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
