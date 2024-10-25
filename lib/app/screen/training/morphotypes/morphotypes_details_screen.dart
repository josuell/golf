import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/training/provider/morphotypes_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/morphotype_metadata_model.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/trajectory_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan_screen.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/custom_better_player.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/date_time_utils.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class MorphotypesDetailsScreen extends StatefulWidget {
  final TrajectoryModel trajectory;
  final String title;
  const MorphotypesDetailsScreen({
    super.key,
    required this.trajectory,
    required this.title,
  });

  @override
  State<MorphotypesDetailsScreen> createState() =>
      _MorphotypesDetailsScreenState();
}

class _MorphotypesDetailsScreenState extends State<MorphotypesDetailsScreen> {
  late BetterPlayerController _betterPlayerController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isInitialised = false;
  int currentTabIndex = ConstantValue.trainingIndex;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await fetchDetails();
    });
    super.initState();
  }

  Future<void> fetchDetails() async {
    var provider = Provider.of<MorphotypesProvider>(context, listen: false);
    await provider.getDetails(trajectory: widget.trajectory);
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      widget.trajectory.details!.video!.videoUrl!,
      videoFormat: BetterPlayerVideoFormat.hls,
      // cacheConfiguration: BetterPlayerCacheConfiguration(
      //   useCache: true,
      //   preCacheSize: 10 * 1024 * 1024,
      //   maxCacheSize: 10 * 1024 * 1024,
      //   maxCacheFileSize: 10 * 1024 * 1024,
      //   key: widget.trajectory.details!.video!.uuid,
      // ),
    );
    _betterPlayerController = BetterPlayerController(
      BetterPlayerConfiguration(
        autoPlay: true,
        placeholder: CustomCachedImage(
          imageUrl: widget.trajectory.details!.video!.thumbnail!,
          defaultImageErrorPath: "${ConstantValue.baseUrl}/image/image.png",
          fit: BoxFit.contain,
        ),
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
    _betterPlayerController.addEventsListener(_previousControllerListener);
  }

  void _previousControllerListener(BetterPlayerEvent event) {
    if ((event.betterPlayerEventType == BetterPlayerEventType.play) ||
        (event.betterPlayerEventType ==
            BetterPlayerEventType.bufferingUpdate) ||
        (event.betterPlayerEventType == BetterPlayerEventType.progress)) {
      if (currentTabIndex != ConstantValue.currentTabIndex) {
        _betterPlayerController.pause();
      }
    }
  }

  @override
  void dispose() {
    _betterPlayerController.removeEventsListener(_previousControllerListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<MorphotypesProvider>(builder: (context, provider, child) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (provider.hasError) {
          provider.resetError();
          DialogUtils.showMessageDialog(
            context,
            text: word.errorOnLoadingPrograms,
            dialogType: DialogType.error,
            primaryButtonText: word.yes,
            primaryButtonColor: ColorsPallete.green60,
            secondaryButtonText: word.no,
            primaryButtonAction: (ctx) {
              fetchDetails();
            },
          );
        }
      });
      return Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
        ),
        key: _scaffoldKey,
        body: SafeArea(
          child: !provider.isLoading && widget.trajectory.details != null
              ? Column(
                  children: [
                    CustomAppBar(
                      title: widget.title,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Expanded(
                      child: Container(
                        color: ColorsPallete.blue80,
                        child: RefreshIndicator(
                          onRefresh: () async {
                            fetchDetails();
                          },
                          color: Colors.white,
                          backgroundColor: ColorsPallete.green60,
                          displacement: 0,
                          edgeOffset: 10,
                          child: ListView(
                            children: [
                              CustomBetterPlayer(
                                controller: _betterPlayerController,
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 16),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        IconTextButton(
                                          height: 26,
                                          isWidthExpanded: false,
                                          iconHeight: 20,
                                          iconSpacer: 0,
                                          isRounded: false,
                                          backgroundColor: Colors.transparent,
                                          icon: SvgPicture.asset(
                                            AppIconAssets.calendarIcon2,
                                            fit: BoxFit.cover,
                                            color: Colors.white,
                                          ),
                                          isUpperCase: false,
                                          isExpanded: false,
                                          textAlign: TextAlign.start,
                                          alignment: MainAxisAlignment.start,
                                          text: word.addToMyPlan,
                                          textStyle: textTheme.displaySmall!,
                                          onPressed: () {
                                            pushWithoutNavBar(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) => AddPlanScreen(
                                                  start: DateTimeUtils
                                                          .weekCorners()
                                                      .$1,
                                                  end: DateTimeUtils
                                                          .weekCorners()
                                                      .$2,
                                                  selectVideo: widget.trajectory
                                                      .details!.video,
                                                ),
                                              ),
                                            );
                                          },
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 0,
                                          ),
                                          fontWeight: FontWeight.normal,
                                        ),
                                        IconTextButton(
                                          height: 26,
                                          isWidthExpanded: false,
                                          isRounded: false,
                                          iconHeight: 12,
                                          icon: widget.trajectory.details!
                                                  .video!.isFavorite!
                                              ? SvgPicture.asset(
                                                  AppIconAssets.starIcon3,
                                                  fit: BoxFit.cover,
                                                )
                                              : SvgPicture.asset(
                                                  AppIconAssets.starIcon2,
                                                  fit: BoxFit.cover,
                                                ),
                                          padding: EdgeInsets.zero,
                                          isUpperCase: false,
                                          isExpanded: false,
                                          textAlign: TextAlign.end,
                                          alignment: MainAxisAlignment.end,
                                          text: widget.trajectory.details!
                                                  .video!.isFavorite!
                                              ? word.removeFromFavorites
                                              : word.addToFavorites,
                                          fontWeight: FontWeight.normal,
                                          textStyle: textTheme.displaySmall!,
                                          backgroundColor: Colors.transparent,
                                          onPressed: () {
                                            var profilProvider =
                                                Provider.of<ProfilProvider>(
                                                    context,
                                                    listen: false);
                                            if (widget.trajectory.details!
                                                .video!.isFavorite!) {
                                              profilProvider.removeFavorite(
                                                uuidList: [
                                                  widget.trajectory.details!
                                                      .video!.uuid
                                                ],
                                              ).then((value) {
                                                setState(() {
                                                  widget
                                                      .trajectory
                                                      .details!
                                                      .video!
                                                      .setFavorite = false;
                                                });
                                              });
                                            } else {
                                              profilProvider.addToFavorite(
                                                uuidList: [
                                                  widget.trajectory.details!
                                                      .video!.uuid
                                                ],
                                                trainingType:
                                                    TrainingType.morphotype,
                                              ).then((value) {
                                                setState(() {
                                                  widget
                                                      .trajectory
                                                      .details!
                                                      .video!
                                                      .setFavorite = true;
                                                });
                                              });
                                            }
                                          },
                                        )
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    Row(
                                      children: [
                                        NetworkCircleAvatar(
                                          imageUrl: widget.trajectory.details
                                                  ?.professionalImageUrl ??
                                              "",
                                          borderColor: Colors.transparent,
                                          size: 50,
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              word.pro,
                                              style: textTheme.displayMedium!
                                                  .copyWith(
                                                color: Colors.white,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            Text(
                                              widget.trajectory.details
                                                      ?.professionalName ??
                                                  "",
                                              style: textTheme.displayMedium!
                                                  .copyWith(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 2),
                                      child: Column(
                                        children: List.generate(
                                            widget.trajectory.details?.metadata
                                                    ?.length ??
                                                0, (index) {
                                          var metadata = widget.trajectory
                                              .details!.metadata![index];
                                          return Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 5,
                                            ),
                                            child: ExpandedTextsBloc(
                                              leading: Row(
                                                children: [
                                                  const Icon(
                                                    FontAwesomeIcons.check,
                                                    color:
                                                        ColorsPallete.green60,
                                                    size: 12,
                                                  ),
                                                  const SizedBox(
                                                    width: 8,
                                                  ),
                                                  Text(
                                                    "${metadata.title} :",
                                                    style: textTheme
                                                        .displayLarge!
                                                        .copyWith(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  )
                                                ],
                                              ),
                                              ending: _buildMetadata(
                                                metadata.type,
                                                metadata.value,
                                              ),
                                              addDivider: false,
                                            ),
                                          );
                                        }),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 4),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(
                                            height: 20,
                                          ),
                                          const Divider(
                                            color: Colors.white,
                                          ),
                                          const SizedBox(
                                            height: 20,
                                          ),
                                          Text(
                                            "${word.description} :",
                                            style: textTheme.displayLarge!
                                                .copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 8,
                                          ),
                                          Text(
                                            widget.trajectory.details
                                                    ?.description ??
                                                "",
                                            style: textTheme.displayMedium!
                                                .copyWith(color: Colors.white),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                )
              : Container(
                  color: ColorsPallete.blue80,
                  child: const Center(
                    child: Loader(
                      color: Colors.white,
                    ),
                  ),
                ),
        ),
      );
    });
  }

  Widget _buildMetadata(MorphotypeMetaDataType type, String value) {
    late Widget widget;
    switch (type) {
      case MorphotypeMetaDataType.star:
        widget = RatingStars(
          value: double.tryParse(value)!,
          onValueChanged: (v) {},
          starBuilder: (index, color) => SvgPicture.asset(
            AppIconAssets.starIcon,
            color: color,
          ),
          starCount: 5,
          starSize: 16,
          valueLabelColor: Colors.transparent,
          valueLabelTextStyle: const TextStyle(
            color: Colors.transparent,
          ),
          maxValue: 5,
          starSpacing: 2,
          animationDuration: const Duration(milliseconds: 1000),
          valueLabelPadding:
              const EdgeInsets.symmetric(vertical: 1, horizontal: 8),
          valueLabelMargin: const EdgeInsets.only(right: 8),
          starOffColor: Colors.white,
          starColor: ColorsPallete.orange30,
        );
        break;
      case MorphotypeMetaDataType.text:
        widget = Text(
          value.toString(),
          style: Theme.of(context)
              .textTheme
              .displayMedium!
              .copyWith(color: Colors.white),
        );
        break;
    }

    return widget;
  }
}
