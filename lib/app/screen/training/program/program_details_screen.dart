import 'dart:async';
import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/screen/purchase/purchase_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/program/complete_program_screen.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_bottom_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_column_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/custom_better_player.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../features/testing/provider/testing_home_provider.dart';
import '../../../features/testing/provider/testing_provider.dart';

class ProgramDetailsScreen extends StatefulWidget {
  final String subProgramTitle;
  final int subProgramID;
  final String subProgramUuid;
  final bool? isFromTest;
  final BetterPlayerController? previousController;

  const ProgramDetailsScreen({
    super.key,
    required this.subProgramTitle,
    required this.subProgramID,
    required this.subProgramUuid,
    this.isFromTest = false,
    this.previousController,
  });

  @override
  State<ProgramDetailsScreen> createState() => _ProgramDetailsScreenState();
}

class _ProgramDetailsScreenState extends State<ProgramDetailsScreen> {
  bool isPushed = false;
  BetterPlayerController? _betterPlayerController;
  bool isOnScreen = true;
  bool activateBackButton = false;
  bool forcePlay = false;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isInitialised = false;
  int? maxLines = 6;
  bool isDisposed = false;
  final int currentTabIndex = ConstantValue.trainingIndex;
  BetterPlayerController? _previousController;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      Provider.of<HelperProvider>(context, listen: false).resetRedirection(
        isRedirected: false,
      );
      await fetchDetails();
    });
    super.initState();

    _previousController = widget.previousController;
    if (_previousController != null) {
      _previousController!.addEventsListener(_previousControllerListener);
    }
  }

  Future<void> fetchDetails({bool refetch = false}) async {
    var provider = Provider.of<ProgramProvider>(context, listen: false);
    await provider.getSubProgramDetails(widget.subProgramUuid).then((value) {
      BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
        BetterPlayerDataSourceType.network,
        provider.subProgramDetails!.video!.videoUrl!,
        videoFormat: BetterPlayerVideoFormat.hls,
      );
      _betterPlayerController = BetterPlayerController(
        const BetterPlayerConfiguration(
          autoPlay: false,
          showPlaceholderUntilPlay: true,
          autoDispose: false,
          allowedScreenSleep: false,
          autoDetectFullscreenDeviceOrientation: true,
          autoDetectFullscreenAspectRatio: true,
          deviceOrientationsAfterFullScreen: [
            DeviceOrientation.portraitUp,
            DeviceOrientation.portraitDown,
          ],
          deviceOrientationsOnFullScreen: [
            DeviceOrientation.landscapeLeft,
            DeviceOrientation.landscapeRight,
          ],
        ),
        betterPlayerDataSource: betterPlayerDataSource,
      );
      setState(() {
        isInitialised = true;
      });
      _betterPlayerController!.addEventsListener(_globalControllerListener);
    });
  }

  void _previousControllerListener(BetterPlayerEvent event) {
    if ((event.betterPlayerEventType == BetterPlayerEventType.play) ||
        (event.betterPlayerEventType == BetterPlayerEventType.bufferingUpdate) ||
        (event.betterPlayerEventType == BetterPlayerEventType.progress)) {
      if (currentTabIndex != ConstantValue.currentTabIndex) {
        _previousController!.pause();
      }
    }
  }

  void _globalControllerListener(BetterPlayerEvent event) {
    if ((event.betterPlayerEventType == BetterPlayerEventType.play) ||
        (event.betterPlayerEventType == BetterPlayerEventType.bufferingUpdate) ||
        (event.betterPlayerEventType == BetterPlayerEventType.progress)) {
      if (currentTabIndex != ConstantValue.currentTabIndex) {
        _betterPlayerController!.pause();
      }
    } else if ((event.betterPlayerEventType == BetterPlayerEventType.initialized) && !forcePlay) {
      _betterPlayerController!.play();
      setState(() {
        forcePlay = true;
      });
    }
  }

  @override
  void dispose() async {
    if (widget.previousController != null) {
      _previousController!.removeEventsListener(_previousControllerListener);
    }
    if (_betterPlayerController != null) {
      _betterPlayerController!.pause();
      _betterPlayerController!.dispose();
      _betterPlayerController!.removeEventsListener(_globalControllerListener);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer2<ProgramProvider, HelperProvider>(
      builder: (context, programProvider, helperProvider, _) {
        SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
          if (programProvider.hasError) {
            programProvider.setErrorValue(hasError: false);
            DialogUtils.snackBar(context, message: word.errorOnLoadingPrograms);
          }
        });
        return Scaffold(
          key: _scaffoldKey,
          body: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.light,
            child: programProvider.isLoading && !isInitialised
                ? const Center(
                    child: Loader(),
                  )
                : Column(
                    children: [
                      Column(
                        children: [
                          Visibility(
                            visible: programProvider.subProgramDetails == null,
                            child: const SafeArea(
                              bottom: false,
                              child: CustomAppBar(
                                isWhite: false,
                              ),
                            ),
                          ),
                          Visibility(
                            visible: programProvider.subProgramDetails != null && programProvider.subProgramDetails!.video!.videoUrl!.isEmpty,
                            child: CustomAppBar(
                              isWhite: false,
                              autoPop: widget.isFromTest!,
                              onPressed: () async {
                                if (widget.isFromTest!) {
                                  if (!context.mounted) {
                                    TestingHomeProvider provider = Provider.of<TestingHomeProvider>(context, listen: false);
                                    TestingProvider testprovider = Provider.of<TestingProvider>(context, listen: false);
                                    await provider.getTestingHomeData(context).then((value) {
                                      testprovider.resetTestOptions();
                                      if (!context.mounted) {
                                        return;
                                      }
                                      Navigator.of(context).popUntil(ModalRoute.withName(word.start));
                                    });
                                  }
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      (programProvider.subProgramDetails == null)
                          ? Expanded(
                              child: RefreshIndicator(
                                onRefresh: () async {
                                  fetchDetails(refetch: true);
                                },
                                color: Colors.white,
                                backgroundColor: ColorsPallete.green60,
                                displacement: 50,
                                edgeOffset: 10,
                                child: ListView(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 16),
                                      width: 50,
                                      height: MediaQuery.of(context).size.height - 160,
                                      child: NoDataBloc(),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : Expanded(
                              child: Column(
                                children: [
                                  Visibility(
                                    visible: programProvider.subProgramDetails!.video!.videoUrl!.isNotEmpty,
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        CustomBetterPlayer(
                                          controller: _betterPlayerController!,
                                          thumbnailUrl: programProvider.subProgramDetails!.video!.thumbnail!,
                                        ),
                                        Positioned(
                                          top: 50,
                                          child: SizedBox(
                                            width: MediaQuery.of(context).size.width,
                                            child: const CustomAppBar(
                                              isWhite: true,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Visibility(
                                    visible: programProvider.subProgramDetails != null,
                                    child: Expanded(
                                      child: RefreshIndicator(
                                        onRefresh: () async {
                                          fetchDetails(refetch: true);
                                        },
                                        color: Colors.white,
                                        backgroundColor: ColorsPallete.green60,
                                        displacement: 50,
                                        edgeOffset: 10,
                                        child: ListView(
                                          padding: EdgeInsets.zero,
                                          shrinkWrap: true,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 16),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          "${word.welcome2} ${programProvider.subProgramDetails!.name}",
                                                          overflow: TextOverflow.clip,
                                                          style:
                                                              textTheme.titleSmall!.copyWith(fontSize: 24, overflow: TextOverflow.clip, height: 1.3),
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        width: 20,
                                                      ),
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          CustomColumnButton(
                                                            leading: SvgPicture.asset(
                                                              AppIconAssets.shareIcon,
                                                              height: 35,
                                                              width: 35,
                                                              fit: BoxFit.cover,
                                                            ),
                                                            text: Text(
                                                              word.share,
                                                              style: textTheme.displayMedium!.copyWith(
                                                                color: ColorsPallete.blue80,
                                                                fontSize: 10,
                                                                fontWeight: FontWeight.bold,
                                                              ),
                                                            ),
                                                            onPressed: () {
                                                              String title = widget.subProgramTitle;
                                                              int id = widget.subProgramID;
                                                              String url = "${ConstantValue.baseUrl}/share?program_title=$title&&program_id=$id";
                                                              Uri uri = Uri.parse(url);
                                                              Share.shareUri(uri);
                                                            },
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  LayoutBuilder(builder: (context, constaints) {
                                                    var text = programProvider.subProgramDetails!.description!;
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
                                                  const SizedBox(
                                                    height: 15,
                                                  ),
                                                  Container(
                                                    width: double.maxFinite,
                                                    decoration: BoxDecoration(color: ColorsPallete.blue80, borderRadius: BorderRadius.circular(16)),
                                                    padding: const EdgeInsets.all(20),
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          word.informations.toUpperCase(),
                                                          style: textTheme.titleSmall!.copyWith(
                                                            color: Colors.white,
                                                            fontSize: 20,
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          height: 16,
                                                        ),
                                                        ExpandedTextsBloc(
                                                          addDivider: false,
                                                          leading: Text(
                                                            word.goal,
                                                            style: textTheme.displayLarge!.copyWith(
                                                              color: Colors.white,
                                                              fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                          ending: Text(
                                                            programProvider.subProgramDetails?.objectif ?? "",
                                                            style: textTheme.displayMedium!.copyWith(
                                                              color: ColorsPallete.gray10,
                                                              fontSize: 14,
                                                              fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          height: 16,
                                                        ),
                                                        ExpandedTextsBloc(
                                                          addDivider: false,
                                                          leading: Text(
                                                            word.level,
                                                            style: textTheme.displayLarge!.copyWith(
                                                              color: Colors.white,
                                                              fontSize: 16,
                                                              fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                          ending: Text(
                                                            programProvider.subProgramDetails?.playerLevel ?? "",
                                                            style: textTheme.displayMedium!.copyWith(
                                                              color: ColorsPallete.gray10,
                                                              fontSize: 14,
                                                              fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          height: 16,
                                                        ),
                                                        ExpandedTextsBloc(
                                                          addDivider: false,
                                                          leading: Text(
                                                            word.duration,
                                                            style: textTheme.displayLarge!.copyWith(
                                                              color: Colors.white,
                                                              fontSize: 16,
                                                              fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                          ending: Text(
                                                            programProvider.subProgramDetails?.duration ?? "",
                                                            style: textTheme.displayMedium!.copyWith(
                                                              color: ColorsPallete.gray10,
                                                              fontSize: 14,
                                                              fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          height: 20,
                                                        ),
                                                        Text(
                                                          word.needs,
                                                          style: textTheme.displayLarge!.copyWith(
                                                            color: Colors.white,
                                                            fontSize: 16,
                                                            fontWeight: FontWeight.bold,
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          height: 10,
                                                        ),
                                                        Visibility(
                                                          visible: programProvider.subProgramDetails!.needsAndMaterials != null,
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: List.generate(
                                                              programProvider.subProgramDetails!.needsAndMaterials!.length,
                                                              (index) => Text(
                                                                "•\t\t ${programProvider.subProgramDetails!.needsAndMaterials![index]}",
                                                                style: textTheme.displayMedium!.copyWith(
                                                                  color: ColorsPallete.gray10,
                                                                  fontSize: 12,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Visibility(
                                                          visible: programProvider.subProgramDetails!.coachs!.isNotEmpty,
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              const SizedBox(
                                                                height: 32,
                                                              ),
                                                              Text(
                                                                word.coachs.toUpperCase(),
                                                                style: textTheme.titleSmall!.copyWith(
                                                                  color: Colors.white,
                                                                  fontSize: 20,
                                                                ),
                                                              ),
                                                              const SizedBox(
                                                                height: 16,
                                                              ),
                                                              SizedBox(
                                                                height: 60,
                                                                child: ListView.builder(
                                                                  scrollDirection: Axis.horizontal,
                                                                  itemCount: programProvider.subProgramDetails!.coachs!.length,
                                                                  itemBuilder: (context, index) {
                                                                    var coach = programProvider.subProgramDetails!.coachs![index];
                                                                    return Container(
                                                                      margin: const EdgeInsets.only(right: 15),
                                                                      child: Column(
                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                        children: [
                                                                          NetworkCircleAvatar(
                                                                            borderColor: Colors.white,
                                                                            imageUrl: coach.imageUrl,
                                                                          ),
                                                                          Text(
                                                                            coach.firstname!,
                                                                            textAlign: TextAlign.center,
                                                                            style: textTheme.displayMedium!.copyWith(
                                                                              color: Colors.white,
                                                                              fontWeight: FontWeight.bold,
                                                                            ),
                                                                          )
                                                                        ],
                                                                      ),
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SafeArea(
                                    top: false,
                                    child: ExpandedBottomBar(
                                      iconSize: 25,
                                      iconColor: ColorsPallete.blue80,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          CustomTextButton(
                                            text: word.viewFullProgram,
                                            onPressed: () {
                                              _betterPlayerController!.pause();
                                              pushWithNavBar(
                                                context,
                                                MaterialPageRoute(
                                                  maintainState: true,
                                                  builder: (_) {
                                                    return CompleteProgram(
                                                      subProgramTitle: widget.subProgramTitle,
                                                      subProgramDetails: programProvider.subProgramDetails!,
                                                      previousController: _betterPlayerController!,
                                                      isFromPayment: false,
                                                    );
                                                  },
                                                ),
                                              );
                                            },
                                          ),
                                          Visibility(
                                            visible: !programProvider.subProgramDetails!.isEnabled!,
                                            child: Column(
                                              children: [
                                                const SizedBox(
                                                  height: 16,
                                                ),
                                                CustomTextButton(
                                                  text: word.buyProgram,
                                                  backgroundColor: ColorsPallete.blue80,
                                                  onPressed: () {
                                                    _betterPlayerController!.pause();
                                                    setState(() {
                                                      isOnScreen = false;
                                                    });
                                                    pushWithNavBar(
                                                      context,
                                                      MaterialPageRoute(
                                                        maintainState: false,
                                                        builder: (_) {
                                                          return PurchaseScreen(
                                                            isOffer: false,
                                                            offerModel: programProvider.subProgramDetails!.offer!,
                                                            imageUrl: programProvider.subProgramDetails!.imageUrl!,
                                                            subProgramDetails: programProvider.subProgramDetails,
                                                            title: widget.subProgramTitle,
                                                            previousController: _betterPlayerController!,
                                                          );
                                                        },
                                                      ),
                                                    );
                                                    setState(() {
                                                      isOnScreen = true;
                                                    });
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
