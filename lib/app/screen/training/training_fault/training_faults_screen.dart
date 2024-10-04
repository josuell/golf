import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/provider/training_fault_provider.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/section_training_faults_model.dart';
import 'package:inside_golf_mobile/app/screen/training/training_fault/training_fault_details_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/training_fault_widget.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/custom_better_player.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
// import 'package:inside_golf_mobile/utils/common.dart';

class TrainingFaultsScreen extends StatefulWidget {
  const TrainingFaultsScreen({super.key});

  @override
  State<TrainingFaultsScreen> createState() => _TrainingFaultsScreenState();
}

class _TrainingFaultsScreenState extends State<TrainingFaultsScreen>
    with AutomaticKeepAliveClientMixin {
  List<SectionTrainingFaultModel>? fromSearch;
  late BetterPlayerController _betterPlayerController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isInitialised = false;
  bool isDisposed = false;

  final int currentTabIndex = ConstantValue.trainingIndex;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _fetchData();
    });
    super.initState();
  }

  Future<void> _fetchData({bool refetch = false}) async {
    var provider = Provider.of<TrainingFaultProvider>(context, listen: false);
    await provider.getTrainingFaults();
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      provider.trainingFaultParams.videoUrl!,
      videoFormat: BetterPlayerVideoFormat.hls,
      // cacheConfiguration: BetterPlayerCacheConfiguration(
      //   useCache: true,
      //   preCacheSize: 10 * 1024 * 1024,
      //   maxCacheSize: 10 * 1024 * 1024,
      //   maxCacheFileSize: 10 * 1024 * 1024,
      //   key: provider.trainingFaultParams.uuid!,
      // ),
    );
    _betterPlayerController = BetterPlayerController(
      BetterPlayerConfiguration(
        autoPlay: true,
        autoDispose: false,
        placeholder: CustomCachedImage(
          imageUrl: provider.trainingFaultParams.thumbnail!,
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
    isDisposed = true;
    _betterPlayerController.pause();
    _betterPlayerController.dispose();
    _betterPlayerController.removeEventsListener(_previousControllerListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<TrainingFaultProvider>(
      builder: (context, provider, child) {
        SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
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
                _fetchData();
              },
            );
          }
        });
        return PopScope(
          canPop: false,
          child: Scaffold(
            key: _scaffoldKey,
            body: SafeArea(
              child: !provider.isLoading &&
                      provider.trainingFaultParams.videoUrl != null &&
                      isInitialised
                  ? Column(
                      children: [
                        CustomAppBar(
                          title: AppLocalizations.of(context)!.trainingFault,
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                          child: CustomTextField(
                            hintText: AppLocalizations.of(context)!.searchFault,
                            onChange: (value) {
                              Provider.of<TrainingFaultProvider>(context,
                                      listen: false)
                                  .searchTrainingFault(value);
                            },
                            validator: (validator) => null,
                            prefixIcon: Container(
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 5),
                              padding: const EdgeInsets.all(5),
                              height: 38,
                              width: 38,
                              child: SvgPicture.asset(
                                AppIconAssets.searchIcon,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 24,
                        ),
                        Expanded(
                          child: RefreshIndicator(
                            onRefresh: () async {
                              _fetchData(refetch: true);
                            },
                            color: Colors.white,
                            backgroundColor: ColorsPallete.green60,
                            displacement: 50,
                            edgeOffset: 10,
                            child: ListView(
                              children: [
                                CustomBetterPlayer(
                                  isDisposed: isDisposed,
                                  controller: _betterPlayerController,
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    children: [
                                      Text(
                                        provider.trainingFaultParams
                                                .description ??
                                            "",
                                        style: textTheme.displayLarge!.copyWith(
                                          color: ColorsPallete.blue80,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 24,
                                      ),
                                      ListView.builder(
                                        shrinkWrap: true,
                                        itemCount:
                                            provider.trainingFromSearch.length,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          var section = provider
                                              .trainingFromSearch[index];
                                          return Container(
                                            margin: const EdgeInsets.symmetric(
                                              vertical: 8,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  section.title,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .titleSmall!
                                                      .copyWith(
                                                        fontSize: 20,
                                                      ),
                                                ),
                                                const SizedBox(
                                                  height: 16,
                                                ),
                                                SizedBox(
                                                  height: 141,
                                                  child: ListView.builder(
                                                    physics:
                                                        const ClampingScrollPhysics(),
                                                    shrinkWrap: true,
                                                    itemCount:
                                                        section.faults.length,
                                                    scrollDirection:
                                                        Axis.horizontal,
                                                    itemBuilder:
                                                        (context, index) {
                                                      final fault =
                                                          section.faults[index];
                                                      return TrainingFaultWidget(
                                                        fault: fault,
                                                        onFaultPressed: () {
                                                          _betterPlayerController
                                                              .pause();
                                                          pushWithNavBar(
                                                              context,
                                                              MaterialPageRoute(
                                                                builder: (_) =>
                                                                    TrainingFaultDetailsScreen(
                                                                  fault: fault,
                                                                  isFromHome:
                                                                      false,
                                                                  previousController:
                                                                      _betterPlayerController,
                                                                ),
                                                              ));
                                                        },
                                                      );
                                                    },
                                                  ),
                                                )
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                )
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
          ),
        );
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}
