import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/coach_container.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/program_step_plan_video.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';

class ProgramStepScreen extends StatefulWidget {
  final ProgramPlanModel completeProgramNstep;
  final bool? isEnabled;
  final Future<void> Function() onRefresh;

  const ProgramStepScreen({
    super.key,
    required this.completeProgramNstep,
    this.isEnabled = false,
    required this.onRefresh,
  });

  @override
  State<ProgramStepScreen> createState() => _ProgramStepScreenState();
}

class _ProgramStepScreenState extends State<ProgramStepScreen> {
  bool onError = false;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer3<ProgramProvider, HelperProvider, ProfilProvider>(
      builder: (context, programProvider, helperProvider, profilProvider, _) {
        SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
          if (programProvider.hasError) {
            programProvider.setErrorValue(hasError: false);
            DialogUtils.showMessageDialog(
              context,
              text: word.errorOnLoadingPrograms,
              dialogType: DialogType.error,
              primaryButtonText: word.cancel,
              primaryButtonColor: ColorsPallete.green60,
              primaryButtonAction: (ctx) {
                programProvider.setErrorValue(hasError: false);
              },
            );
          }
        });
        return LoaderWrapper(
          isLoading: programProvider.isLoading || profilProvider.isLoading,
          child: Scaffold(
            body: AnnotatedRegion<SystemUiOverlayStyle>(
              value: SystemUiOverlayStyle.light,
              child: Column(
                children: [
                  SizedBox(
                    height: 177,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomCachedImage(
                            imageUrl: widget.completeProgramNstep.imageUrl!,
                          ),
                        ),
                        Positioned(
                          top: Platform.isIOS ? 50 : 30,
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: CustomAppBar(
                              title: widget.completeProgramNstep.name,
                              isWhite: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: widget.onRefresh,
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(
                          parent: BouncingScrollPhysics(),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.completeProgramNstep
                                        .stepPlanDescription,
                                    overflow: TextOverflow.clip,
                                    style: textTheme.displayMedium!
                                        .copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        color: ColorsPallete.blue),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            SizedBox(
                                              height: 60,
                                              child: CoachContainer(
                                                coaches: widget
                                                    .completeProgramNstep
                                                    .coaches!,
                                              ),
                                            ),
                                            verticalDivider(),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Text(
                                              "${word.lesson} : ${widget.completeProgramNstep.stepPlanList.length}",
                                              style: textTheme.displayLarge!
                                                  .copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            verticalDivider(),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            SvgPicture.asset(
                                              AppIconAssets.browserIcon,
                                              height: 15,
                                              width: 17,
                                              fit: BoxFit.cover,
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Text(
                                              FormatStringUtils.formatDuration(
                                                widget.completeProgramNstep
                                                    .planDuration(),
                                              ),
                                              style: textTheme.displayLarge!
                                                  .copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(word.realize,
                                                style: textTheme.displayLarge),
                                            Expanded(
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "${widget.completeProgramNstep.stepCompletedInPercent().toStringAsFixed(2)}%",
                                                    style: textTheme
                                                        .displayMedium!
                                                        .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: ColorsPallete
                                                          .orange60,
                                                    ),
                                                  ),
                                                  LinearPercentIndicator(
                                                    lineHeight: 15,
                                                    backgroundColor:
                                                        Colors.white,
                                                    percent: widget
                                                            .completeProgramNstep
                                                            .stepCompletedInPercent() /
                                                        100,
                                                    barRadius:
                                                        const Radius.circular(
                                                            8),
                                                    progressColor:
                                                        ColorsPallete.orange60,
                                                  )
                                                ],
                                              ),
                                            ),
                                            Text(word.realize2,
                                                style: textTheme.displayLarge),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ListView.builder(
                              padding: const EdgeInsets.all(16),
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: widget
                                  .completeProgramNstep.stepPlanList.length,
                              itemBuilder: (context, index) {
                                if (widget.completeProgramNstep.stepPlanList
                                        .isEmpty &&
                                    !programProvider.isLoading) {
                                  return const NoDataBloc();
                                }
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 16),
                                  child: ProgramStepPlanVideo(
                                    stepPlan: widget.completeProgramNstep
                                        .stepPlanList[index],
                                    isEnabled: widget.isEnabled,
                                    onFavorite: (isFavorite) {
                                      setState(() {
                                        widget
                                            .completeProgramNstep
                                            .stepPlanList[index]
                                            .video
                                            .setFavorite = isFavorite;
                                      });
                                    },
                                    onCompleted: () async {
                                      await Provider.of<ProgramProvider>(
                                              context,
                                              listen: false)
                                          .changeVideAcquiredValue(
                                        video: widget.completeProgramNstep
                                            .stepPlanList[index].video,
                                        isAcquired: !widget
                                            .completeProgramNstep
                                            .stepPlanList[index]
                                            .video
                                            .isCompleted,
                                      )
                                          .then(
                                        (value) {
                                          setState(() {
                                            widget
                                                    .completeProgramNstep
                                                    .stepPlanList[index]
                                                    .video
                                                    .setComplete =
                                                !widget
                                                    .completeProgramNstep
                                                    .stepPlanList[index]
                                                    .video
                                                    .isCompleted;
                                          });
                                        },
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                            const SizedBox(
                              height: 100,
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget verticalDivider() {
    return Container(
      height: 20,
      width: 1,
      color: ColorsPallete.blue80,
    );
  }
}
