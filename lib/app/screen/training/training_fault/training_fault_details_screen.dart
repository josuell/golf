import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/provider/training_fault_provider.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_model.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/list_tile/correction_list_tile.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/video_utils.dart';
import 'package:provider/provider.dart';

class TrainingFaultDetailsScreen extends StatefulWidget {
  final TrainingFaultModel fault;

  const TrainingFaultDetailsScreen({super.key, required this.fault});

  @override
  State<TrainingFaultDetailsScreen> createState() =>
      _TrainingFaultDetailsScreenState();
}

class _TrainingFaultDetailsScreenState
    extends State<TrainingFaultDetailsScreen> {
  late BetterPlayerController _betterPlayerController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isInitialised = true;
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
      "https://spin360.madiapps.com/hls/playlist.m3u8",
      videoFormat: BetterPlayerVideoFormat.hls,
      cacheConfiguration: const BetterPlayerCacheConfiguration(
        useCache: true,
        preCacheSize: 10 * 1024 * 1024,
        maxCacheSize: 10 * 1024 * 1024,
        maxCacheFileSize: 10 * 1024 * 1024,

        ///Android only option to use cached video between app sessions
        key: "testCacheKey",
      ),
    );
    _betterPlayerController = BetterPlayerController(
      const BetterPlayerConfiguration(
        autoPlay: true,
        aspectRatio: 16 / 9,
        controlsConfiguration: BetterPlayerControlsConfiguration(
          enableQualities: true, // Enable quality control options
        ),
      ),
      betterPlayerDataSource: betterPlayerDataSource,
    );
  }

  @override
  void dispose() {
    _betterPlayerController.dispose();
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
        return Scaffold(
          key: _scaffoldKey,
          body: SafeArea(
            child: !provider.isLoading &&
                    provider.trainingFaultDetails.videoUrl != null
                ? Column(
                    children: [
                      CustomAppBar(
                          title: provider.trainingFaultDetails.title ?? ""),
                      const SizedBox(
                        height: 24,
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              AspectRatio(
                                aspectRatio: 16 / 9,
                                child: !isInitialised
                                    ? Container(
                                        color: Colors.black,
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            Positioned.fill(
                                              child: CustomCachedImage(
                                                imageUrl: provider
                                                        .trainingFaultDetails
                                                        .thumbnail ??
                                                    "${ConstantValue.baseUrl}/image/image.png",
                                              ),
                                            ),
                                            const CircularProgressIndicator(
                                              color: Colors.white,
                                            ),
                                          ],
                                        ),
                                      )
                                    : BetterPlayer(
                                        controller: _betterPlayerController,
                                      ),
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      provider.trainingFaultDetails.subTitle!,
                                      style: textTheme.displayLarge!.copyWith(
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
                                itemCount: provider.trainingFaultDetails
                                        .solutions?.length ??
                                    0,
                                itemBuilder: (context, index) {
                                  final solution = provider
                                      .trainingFaultDetails.solutions![index];
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    margin: const EdgeInsets.only(bottom: 16),
                                    child: CorrectionListTile(
                                      title: solution.title,
                                      videoUrl: solution.video.videoUrl!,
                                      thumbnail: solution.video.thumbnail!,
                                      description: solution.description,
                                      onThumbnailClicked: () {
                                        _betterPlayerController.pause();
                                        VideoUtils.displayVideo(
                                          context: context,
                                          videoId: FormatStringUtils
                                              .parseVimeoUrlToID(
                                            solution.video.videoUrl!,
                                          ),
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
                      )
                    ],
                  )
                : const Center(
                    child: Loader(),
                  ),
          ),
        );
      },
    );
  }
}
