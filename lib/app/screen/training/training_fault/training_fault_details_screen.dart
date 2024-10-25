import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/training/provider/training_fault_provider.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_model.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/custom_better_player.dart';
import 'package:inside_golf_mobile/app/widgets/list_tile/correction_list_tile.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/video_utils.dart';
import 'package:provider/provider.dart';

class TrainingFaultDetailsScreen extends StatefulWidget {
  final TrainingFaultModel fault;
  final bool? isFromHome;
  final BetterPlayerController? previousController;

  const TrainingFaultDetailsScreen({
    super.key,
    required this.fault,
    this.isFromHome = true,
    this.previousController,
  });

  @override
  State<TrainingFaultDetailsScreen> createState() =>
      _TrainingFaultDetailsScreenState();
}

class _TrainingFaultDetailsScreenState
    extends State<TrainingFaultDetailsScreen> {
  late BetterPlayerController _betterPlayerController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final int currentTabIndex = ConstantValue.trainingIndex;
  bool isInitialised = false;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await getFaultDetails();
    });
    super.initState();
  }

  getFaultDetails() async {
    var provider = Provider.of<TrainingFaultProvider>(context, listen: false);
    await provider.getTrainingFaultDetails(faultId: widget.fault);
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      provider.trainingFaultDetails.videoUrl!,
      videoFormat: BetterPlayerVideoFormat.hls,
      // cacheConfiguration: BetterPlayerCacheConfiguration(
      //   useCache: true,
      //   preCacheSize: 10 * 1024 * 1024,
      //   maxCacheSize: 10 * 1024 * 1024,
      //   maxCacheFileSize: 10 * 1024 * 1024,
      //   key: provider.trainingFaultDetails.uuid!,
      // ),
    );
    _betterPlayerController = BetterPlayerController(
      BetterPlayerConfiguration(
        autoPlay: true,
        placeholder: CustomCachedImage(
          imageUrl: provider.trainingFaultDetails.thumbnail!,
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
    setState(() {
      isInitialised = true;
    });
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
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<TrainingFaultProvider>(
      builder: (context, provider, child) {
        SchedulerBinding.instance.addPostFrameCallback(
          (_) {
            if (provider.hasError) {
              provider.resetError();
              DialogUtils.showMessageDialog(
                context,
                text: word.errorOnLoadingPrograms,
                dialogType: DialogType.error,
                primaryButtonText: word.yes,
                primaryButtonColor: ColorsPallete.green60,
                secondaryButtonText: word.no,
                autoCloseOnPrimaryButtonClicked: true,
                autoCloseOnSencondButtonClicked: true,
                primaryButtonAction: (ctx) {
                  getFaultDetails();
                },
              );
            }
          },
        );
        return PopScope(
          canPop: false,
          child: Scaffold(
            key: _scaffoldKey,
            body: SafeArea(
              child: !provider.isLoading &&
                      provider.trainingFaultDetails.videoUrl != null &&
                      isInitialised
                  ? Column(
                      children: [
                        CustomAppBar(
                          title: provider.trainingFaultDetails.title ?? "",
                        ),
                        const SizedBox(
                          height: 24,
                        ),
                        Expanded(
                          child: RefreshIndicator(
                            onRefresh: () async {
                              getFaultDetails();
                            },
                            child: SingleChildScrollView(
                              physics: const AlwaysScrollableScrollPhysics(
                                parent: BouncingScrollPhysics(),
                              ),
                              child: Column(
                                children: [
                                  CustomBetterPlayer(
                                    controller: _betterPlayerController,
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          provider
                                              .trainingFaultDetails.subTitle!,
                                          style:
                                              textTheme.displayLarge!.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: ColorsPallete.blue80,
                                          ),
                                        ),
                                        Visibility(
                                          visible: provider.trainingFaultDetails
                                              .description!.isNotEmpty,
                                          child: Column(
                                            children: [
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              Text(
                                                provider.trainingFaultDetails
                                                    .description!,
                                                style: textTheme.displayMedium,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: provider.trainingFaultDetails
                                            .solutions?.length ??
                                        0,
                                    itemBuilder: (context, index) {
                                      final solution = provider
                                          .trainingFaultDetails
                                          .solutions![index];
                                      return Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
                                        margin:
                                            const EdgeInsets.only(bottom: 16),
                                        child: CorrectionListTile(
                                          title: solution.title,
                                          onFavorite: (isFavorite) {
                                            setState(() {
                                              solution.video.setFavorite =
                                                  isFavorite;
                                            });
                                          },
                                          trainingType:
                                              TrainingType.trainingFaute,
                                          videoUrl: solution.video.videoUrl!,
                                          videoUuid: solution.video.uuid,
                                          thumbnail: solution.video.thumbnail!,
                                          description: solution.description,
                                          isFavorite: solution.video.isFavorite,
                                          duration: solution.video.duration!,
                                          onThumbnailClicked: () {
                                            _betterPlayerController.pause();
                                            VideoUtils.displayVideo(
                                              context: context,
                                              videoUrl:
                                                  solution.video.videoUrl!,
                                              defaultImageUrl:
                                                  solution.video.thumbnail!,
                                              videoModel: solution.video,
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    )
                  : const Center(
                      child: Loader(),
                    ),
            ),
          ),
        );
      },
    );
  }
}
