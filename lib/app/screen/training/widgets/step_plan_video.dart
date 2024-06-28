import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/models/training/program/step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/step_video_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/training_sheet.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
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

  @override
  void initState() {
    print('isCompleted ');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Consumer2<HelperProvider,ProgramProvider>(builder: (context, provider, child,programProvider) {
      return SizedBox(
        height: 104,
        child: Row(
          children: [
            SizedBox(
              width: 104,
              height: 104,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: VideoWidget(
                  defaultImageUrl: widget.stepPlan.video.thumbnail!,
                  video: widget.stepPlan.video,
                  videoId: FormatStringUtils.parseVimeoUrlToID(
                    widget.stepPlan.video.videoUrl!,
                  ),
                  isLocked: !widget.isEnabled!,
                  canDisplayToFullScreen: true,
                  lockIconSize: 25,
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
                      widget.stepPlan.name,
                      style: textTheme.displayMedium!
                          .copyWith(fontWeight: FontWeight.bold),
                      overflow: TextOverflow.clip,
                    ),
                    Row(
                      children: [
                        Expanded(
                            child: Row(
                          children: [
                            Row(
                              children: [
                                IgnorePointer(
                                  child: SizedBox(
                                    width: 30,
                                    child: Checkbox(
                                      value: widget.stepPlan.video.isViewed,
                                      onChanged: (bool? value) async {
                                        // await Provider.of<ProgramProvider>(
                                        //         context,
                                        //         listen: false)
                                        //     .patchVideoStep(widget.stepPlan
                                        //         .video.uuid as StepVideoModel);
                                      },
                                      activeColor: ColorsPallete.green60,
                                    ),
                                  ),
                                ),
                                Text(
                                  word.view,
                                  style: textTheme.displaySmall,
                                ),
                              ],
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Row(
                              children: [
                                SizedBox(
                                  width: 30,
                                  child: Checkbox(
                                    value: widget.stepPlan.video.isCompleted,
                                    onChanged: (value) async {
                                      print("test");
                                      await Provider.of<ProgramProvider>(
                                              context,
                                              listen: false)
                                          .makeVideoAcquired(
                                              widget.stepPlan.video.uuid,
                                              {"isCompleted": true});
                                    },
                                    activeColor: ColorsPallete.green60,
                                  ),
                                ),
                                Text(
                                  word.acquired,
                                  style: textTheme.displaySmall,
                                ),
                              ],
                            ),
                          ],
                        )),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(
                              width: 70,
                              child: IconTextButton(
                                backgroundColor: Colors.transparent,
                                foregroundColor: ColorsPallete.grey60,
                                iconHeight: 15,
                                icon: Image.asset(
                                  AppIconAssets.eyeIcon,
                                  fit: BoxFit.cover,
                                ),
                                isUpperCase: false,
                                isExpanded: false,
                                textAlign: TextAlign.start,
                                alignment: MainAxisAlignment.start,
                                text: word.form,
                                overflow: TextOverflow.clip,
                                style: textTheme.displaySmall!.copyWith(
                                    fontSize:
                                        MediaQuery.sizeOf(context).width / 35),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                        ),
                                        contentPadding: EdgeInsets.zero,
                                        insetPadding:
                                            const EdgeInsets.symmetric(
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
                          ],
                        )
                      ],
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: IconTextButton(
                              backgroundColor: Colors.transparent,
                              foregroundColor: ColorsPallete.grey60,
                              icon: Image.asset(
                                AppIconAssets.calendarIcon,
                                fit: BoxFit.cover,
                                width: 12,
                                height: 12,
                              ),
                              isUpperCase: false,
                              isExpanded: false,
                              textAlign: TextAlign.start,
                              alignment: MainAxisAlignment.start,
                              text: word.addToMyPlan,
                              overflow: TextOverflow.clip,
                              style: textTheme.displaySmall!.copyWith(
                                  fontSize:
                                      MediaQuery.sizeOf(context).width / 35),
                              onPressed: () {},
                              padding: EdgeInsets.zero,
                            ),
                          ),
                          IconTextButton(
                            width: 75,
                            backgroundColor: Colors.transparent,
                            foregroundColor: ColorsPallete.grey60,
                            icon: SvgPicture.asset(
                              AppIconAssets.starIcon,
                              fit: BoxFit.cover,
                              width: 12,
                              height: 12,
                            ),
                            isUpperCase: false,
                            isExpanded: false,
                            textAlign: TextAlign.start,
                            alignment: MainAxisAlignment.start,
                            text: "Favoris",
                            style: textTheme.displaySmall!.copyWith(
                                fontSize:
                                    MediaQuery.sizeOf(context).width / 35),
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
