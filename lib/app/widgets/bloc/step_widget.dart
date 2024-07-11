import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/program_step_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/duration_text.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class StepWidget extends StatelessWidget {
  final ProgramPlanModel plan;
  final bool isEnabled;
  const StepWidget({super.key, required this.plan, required this.isEnabled});

  @override
  Widget build(BuildContext context) {
    final checkIfAllViewed =
        plan.stepPlanList.where((plan) => plan.video.isViewed!).length ==
            plan.stepPlanList.length;
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: () {
        if (isEnabled) {
          pushScreenWithNavBar(
            context,
            ProgramStepScreen(
              completeProgramNstep: plan,
              isEnabled: isEnabled,
            ),
          );
        }
      },
      child: SizedBox(
        height: 120,
        width: MediaQuery.of(context).size.width,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 120,
              height: 120,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CustomCachedImage(
                        imageUrl: plan.imageUrl!,
                        onErrorWidget: Image.asset(AppImageAssets.step),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Visibility(
                      visible: !isEnabled,
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: ColorsPallete.blue80.withOpacity(.6)),
                        child: Center(
                          child: SvgPicture.asset(AppIconAssets.lockIcon2),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plan.name,
                      style: textTheme.displayLarge!.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return SizedBox(
                            height: constraints.maxHeight,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  direction: Axis.horizontal,
                                  children: List.generate(
                                      plan.improvements.length, (index) {
                                    return SizedBox(
                                      width: constraints.maxWidth / 2,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          checkIfAllViewed
                                              ? Image.asset(
                                                  AppIconAssets.checkIcon,
                                                  width: 12,
                                                  height: 12,
                                                  fit: BoxFit.cover,
                                                )
                                              : const Icon(
                                                  FontAwesomeIcons.circleCheck,
                                                  size: 8,
                                                  color: ColorsPallete.grey60,
                                                ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Expanded(
                                            child: Text(
                                              plan.improvements[index],
                                              style: textTheme.displayMedium,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          )
                                        ],
                                      ),
                                    );
                                  }),
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Row(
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
                                              duration: plan.planDuration(),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: GestureDetector(
                                        child: Row(
                                          children: [
                                            SvgPicture.asset(
                                              AppIconAssets.starIcon2,
                                              width: 12,
                                              height: 12,
                                              fit: BoxFit.cover,
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Expanded(
                                              child: Text(
                                                word.addToFavorites,
                                                overflow: TextOverflow.clip,
                                                style: textTheme.displayMedium!
                                                    .copyWith(
                                                  color: ColorsPallete.grey60,
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
