import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_step_plan_model.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/duration_text.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class StepListTile extends StatelessWidget {
  final bool? isEnabled;
  final String imageUrl;
  final String title;
  final bool? checkAll;
  final String videoUuid;
  final List<ProgramStepPlanModel> checkList;
  final void Function()? onTap;
  final void Function()? onChangeFavorite;
  final int? duration;
  final bool isFavorite;
  final TrainingType trainingType;

  const StepListTile({
    super.key,
    this.isEnabled = false,
    required this.imageUrl,
    required this.title,
    this.checkAll = false,
    required this.checkList,
    this.onTap,
    this.duration = 0,
    this.isFavorite = true,
    required this.videoUuid,
    required this.trainingType,
    this.onChangeFavorite,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: checkList.length >= 12 ? (140 + (checkList.length * 4)).toDouble() : 140,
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
                        imageUrl: imageUrl,
                        onErrorWidget: Image.asset(AppImageAssets.step),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Visibility(
                      visible: !isEnabled!,
                      child: Container(
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: ColorsPallete.blue80.withOpacity(.6)),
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
                      title,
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
                                  children: List.generate(checkList.length, (index) {
                                    bool? check = (checkAll != null && checkAll!) ? checkAll : checkList[index].video.isViewed!;
                                    return SizedBox(
                                      width: constraints.maxWidth / 2,
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          check!
                                              ? Image.asset(
                                                  AppIconAssets.circleCheckIcon,
                                                  width: 12,
                                                  height: 12,
                                                  fit: BoxFit.cover,
                                                )
                                              : const Icon(
                                                  FontAwesomeIcons.circleCheck,
                                                  size: 8,
                                                  color: ColorsPallete.gray60,
                                                ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Expanded(
                                            child: Text(
                                              checkList[index].name,
                                              style: textTheme.displaySmall,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          )
                                        ],
                                      ),
                                    );
                                  }),
                                ),
                                SizedBox(
                                  height: checkList.length <= 6 ? 10 : 5,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                              duration: duration!,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    Visibility(
                                      visible: isEnabled!,
                                      child: IconTextButton(
                                        width: 60,
                                        height: 20,
                                        backgroundColor: Colors.transparent,
                                        foregroundColor: ColorsPallete.gray60,
                                        iconHeight: 12,
                                        isRounded: false,
                                        isUpperCase: false,
                                        isExpanded: false,
                                        textAlign: TextAlign.start,
                                        alignment: MainAxisAlignment.start,
                                        text: word.favorite,
                                        fontWeight: FontWeight.normal,
                                        icon: isFavorite
                                            ? SvgPicture.asset(
                                                AppIconAssets.starIcon3,
                                                fit: BoxFit.cover,
                                              )
                                            : SvgPicture.asset(
                                                AppIconAssets.starIcon2,
                                                fit: BoxFit.cover,
                                              ),
                                        textStyle: textTheme.displaySmall!.copyWith(
                                          fontSize: 12.8,
                                        ),
                                        onPressed: () {
                                          if (onChangeFavorite != null) {
                                            onChangeFavorite!();
                                          }
                                        },
                                        padding: EdgeInsets.zero,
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
