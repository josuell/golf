import 'dart:io';

import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/constants/tab_bar_constants.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_details_model.dart';
import 'package:inside_golf_mobile/app/screen/purchase/purchase_program_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/coach_container.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/duration_text.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_bottom_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/step_widget.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class CompleteProgram extends StatefulWidget {
  final String subProgramTitle;
  final SubProgramDetailsModel subProgramDetails;
  final BetterPlayerController? previousController;
  final bool? isFromPayment;

  const CompleteProgram({
    super.key,
    required this.subProgramTitle,
    required this.subProgramDetails,
    this.previousController,
    this.isFromPayment = false,
  });

  @override
  State<CompleteProgram> createState() => _CompleteProgramState();
}

class _CompleteProgramState extends State<CompleteProgram> {
  BetterPlayerController? _previousController;
  int? maxLines = 6;

  @override
  void initState() {
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback((_) async {
      fetchPlan(refetchOnNull: true);
    });

    _previousController = widget.previousController;
    if (_previousController != null) {
      _previousController!.addEventsListener(_previousControllerListener);
    }
  }

  void _previousControllerListener(BetterPlayerEvent event) {
    if (event.betterPlayerEventType == BetterPlayerEventType.play) {
      _previousController!.pause();
    }
  }

  @override
  void dispose() {
    if (_previousController != null) {
      _previousController!.removeEventsListener(_previousControllerListener);
    }
    super.dispose();
  }

  Future<void> fetchPlan({bool refetchOnNull = false}) async {
    var provider = Provider.of<ProgramProvider>(context, listen: false);
    await provider.getCompletePlan(widget.subProgramDetails);
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer3<ProgramProvider, HelperProvider, ProfilProvider>(builder: (context, programProvider, libraryProvider, profilProvider, _) {
      SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
        if (programProvider.hasError) {
          programProvider.setErrorValue(hasError: false);
          DialogUtils.snackBar(context, message: word.errorOnLoadingPrograms);
        }
      });
      return LoaderWrapper(
        isLoading: programProvider.isLoading || profilProvider.isLoading,
        child: PopScope(
          canPop: false,
          child: Scaffold(
            body: AnnotatedRegion<SystemUiOverlayStyle>(
              value: SystemUiOverlayStyle.light,
              child: Column(
                children: [
                  SizedBox(
                    width: double.maxFinite,
                    height: 177,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomCachedImage(
                            imageUrl: widget.subProgramDetails.imageUrl!,
                            onErrorWidget: Image.asset(
                              AppImageAssets.photo2,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          top: Platform.isIOS ? 50 : 30,
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: CustomAppBar(
                              isWhite: true,
                              // autoPop: !widget.isFromPayment!,
                              onPressed: () {
                                // if (widget.isFromPayment!) {
                                //   pushReplacementWithNavBar(
                                //     context,
                                //     MaterialPageRoute(
                                //       builder: (_) => ProgramDetailsScreen(
                                //         subProgramTitle: widget.subProgramTitle,
                                //         subProgramID: widget.subProgramDetails.id!,
                                //         subProgramUuid: widget.subProgramDetails.uuid!,
                                //       ),
                                //     ),
                                //   );
                                // }
                              },
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        fetchPlan(refetchOnNull: true);
                      },
                      color: Colors.white,
                      backgroundColor: ColorsPallete.green60,
                      displacement: 50,
                      edgeOffset: 10,
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(
                          parent: BouncingScrollPhysics(),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.subProgramDetails.description!,
                                    overflow: TextOverflow.clip,
                                    style: textTheme.displayMedium!.copyWith(fontWeight: FontWeight.bold,fontSize: 16, overflow: TextOverflow.clip, height: 1.3),
                                  ),

                                  const SizedBox(
                                    height: 20,
                                  ),
                                  /*todo: add this for see more*/
                                  LayoutBuilder(builder: (context, constaints) {
                                    var text = widget.subProgramDetails.description!;
                                    var textSpan = TextSpan(
                                      text: text,
                                      style: textTheme.displaySmall!.copyWith(
                                        color: ColorsPallete.blue80,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    );
                                    var textPainter = TextPainter(
                                      text: textSpan,
                                      textDirection: TextDirection.ltr,
                                    );

                                    textPainter.layout(
                                      maxWidth: constaints.maxWidth,
                                    );

                                    var lineMetrics = textPainter.computeLineMetrics();
                                    int lineCount = lineMetrics.length;
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          text,
                                          style: textTheme.displaySmall!.copyWith(
                                            color: ColorsPallete.blue80,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: maxLines,
                                          overflow: TextOverflow.clip,
                                        ),
                                        const SizedBox(
                                          height: 20,
                                        ),
                                        Visibility(
                                          visible: lineCount > 6,
                                          child: GestureDetector(
                                            onTap: () {
                                              if (maxLines == null) {
                                                setState(() {
                                                  maxLines = 6;
                                                });
                                              } else {
                                                setState(() {
                                                  maxLines = null;
                                                });
                                              }
                                            },
                                            child: Text(
                                              maxLines == null ? word.seeLess : word.seeMore,
                                              style: textTheme.displayMedium!.copyWith(
                                                decoration: TextDecoration.underline,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                                  /**/
                                  Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      color: ColorsPallete.blue,
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              height: 60,
                                              child: CoachContainer(
                                                coaches: widget.subProgramDetails.coachs!,
                                              ),
                                            ),
                                            verticalDivider(),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Text(
                                              "${word.steps[0].toUpperCase() + word.steps.substring(1)} : ${widget.subProgramDetails.plans.length.toString()}",
                                              style: textTheme.displayLarge!.copyWith(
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
                                            Expanded(
                                              child: DurationText(
                                                duration: widget.subProgramDetails.programDuration(),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              word.realize,
                                              style: textTheme.displayMedium,
                                            ),
                                            const SizedBox(
                                              width: 6,
                                            ),
                                            Expanded(child: Builder(builder: (context) {
                                              var percent = widget.subProgramDetails.percentCompleted().round();
                                              return Column(
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "$percent%",
                                                    style: textTheme.displayMedium!.copyWith(
                                                      fontWeight: FontWeight.bold,
                                                      color: ColorsPallete.orange60,
                                                    ),
                                                  ),
                                                  LinearPercentIndicator(
                                                    lineHeight: 15,
                                                    backgroundColor: Colors.white,
                                                    percent: percent / 100,
                                                    barRadius: const Radius.circular(8),
                                                    progressColor: ColorsPallete.orange60,
                                                  )
                                                ],
                                              );
                                            })),
                                            const SizedBox(
                                              width: 6,
                                            ),
                                            Text(
                                              word.realize2,
                                              style: textTheme.displayMedium,
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  ListView.builder(
                                    itemCount: widget.subProgramDetails.plans.length,
                                    shrinkWrap: true,
                                    padding: EdgeInsets.zero,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      if (widget.subProgramDetails.plans.isEmpty && !programProvider.isLoading) {
                                        return const NoDataBloc();
                                      }
                                      return Container(
                                        margin: const EdgeInsets.symmetric(
                                          vertical: 8,
                                        ),
                                        child: StepWidget(
                                          plan: widget.subProgramDetails.plans[index],
                                          isEnabled: widget.subProgramDetails.isEnabled ?? false,
                                          trainingType: TrainingType.program,
                                          onRefresh: () async {
                                            fetchPlan(refetchOnNull: true);
                                          },
                                          onFavorite: (isFavorite) {
                                            setState(() {
                                              for (var element in widget.subProgramDetails.plans[index].stepPlanList) {
                                                element.video.setFavorite = isFavorite;
                                              }
                                            });
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 100),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Visibility(
                    visible: !widget.subProgramDetails.isEnabled!,
                    child: SafeArea(
                      top: false,
                      child: ExpandedBottomBar(
                        iconSize: 23,
                        iconColor: ColorsPallete.blue80,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomTextButton(
                              text: word.buyFormation,
                              onPressed: () => pushWithNavBar(
                                context,
                                MaterialPageRoute(
                                  builder: (_) {
                                    return PurchaseProgramScreen(
                                      isOffer: false,
                                      offerModel: widget.subProgramDetails.offer!,
                                      title: widget.subProgramTitle,
                                      imageUrl: widget.subProgramDetails.imageUrl,
                                      subProgramDetails: widget.subProgramDetails,
                                    );
                                  },
                                ),
                              ),
                            ),
                            Column(
                              children: [
                                const SizedBox(
                                  height: 16,
                                ),
                                CustomTextButton(
                                  text: word.toSubscribe,
                                  backgroundColor: ColorsPallete.blue80,
                                  onPressed: () {
                                    var provider = Provider.of<HelperProvider>(context, listen: false);
                                    var tabController = provider.persistentTabController;
                                    if (tabController != null) {
                                      tabController.jumpToTab(
                                        BottomTabbarConstants.profil,
                                      );
                                      provider.jumpToTab(
                                        ProfilTabbarConstants.subscribe,
                                      );
                                    }
                                  },
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget verticalDivider() {
    return Container(
      height: 20,
      width: 1,
      color: ColorsPallete.blue80,
    );
  }
}
