import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/provider/training_fault_provider.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_model.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/section_training_faults_model.dart';
import 'package:inside_golf_mobile/app/screen/training/training_fault/training_fault_details_screen.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/training_fault_widget.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:pod_player/pod_player.dart';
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
  late final PodPlayerController controller;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isInitialised = false;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _fetchData();
    });

    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _fetchData({bool refetch = false}) async {
    var provider = Provider.of<TrainingFaultProvider>(context, listen: false);
    await provider.getTrainingFaults();
    controller = PodPlayerController(
      playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(
        FormatStringUtils.parseVimeoUrlToID(
          provider.trainingFaultParams.videoUrl!,
        ),
        httpHeaders: {
          'Authorization': 'Bearer ${ConstantValue.vimeoCredential}'
        },
      ),
      podPlayerConfig: const PodPlayerConfig(
        autoPlay: true,
        isLooping: true,
        videoQualityPriority: [1080, 720, 480, 360],
      ),
    );
    await controller.initialise().then((onValue) {
      controller.play();
      setState(() {
        isInitialised = true;
      });
    });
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
            showDialog(
              context: context,
              builder: (_) => MessageDialog(
                text: word.errorOnLoadingPrograms,
                dialogType: DialogType.error,
                primaryButtonText: word.yes,
                primaryButtonColor: ColorsPallete.green60,
                secondaryButtonText: word.no,
                primaryButtonAction: () {
                  _fetchData();
                },
              ),
            );
          }
        });
        return Scaffold(
          key: _scaffoldKey,
          body: SafeArea(
            child: !provider.isLoading &&
                    provider.trainingFaultParams.videoUrl != null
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
                              AspectRatio(
                                aspectRatio: 16 / 9,
                                child: !isInitialised
                                    ? Container(
                                        color: Colors.black,
                                        child: Center(
                                          child: Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              Positioned.fill(
                                                child: CustomCachedImage(
                                                  imageUrl: provider
                                                          .trainingFaultParams
                                                          .thumbnail ??
                                                      "${ConstantValue.baseUrl}/image/image.png",
                                                ),
                                              ),
                                              const CircularProgressIndicator(
                                                color: Colors.white,
                                              ),
                                            ],
                                          ),
                                        ),
                                      )
                                    : PodVideoPlayer(
                                        controller: controller,
                                        matchVideoAspectRatioToFrame: true,
                                        matchFrameAspectRatioToVideo: true,
                                        videoThumbnail: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: CachedNetworkImageProvider(
                                            provider.trainingFaultParams
                                                    .thumbnail ??
                                                "${ConstantValue.baseUrl}/image/image.png",
                                          ),
                                        ),
                                      ),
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
                                        var section =
                                            provider.trainingFromSearch[index];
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
                                                        bool isInitialised =
                                                            controller
                                                                .isInitialised;
                                                        if (isInitialised) {
                                                          controller.pause();
                                                        }
                                                        pushScreenWithNavBar(
                                                          context,
                                                          TrainingFaultDetailsScreen(
                                                            fault: fault,
                                                          ),
                                                        );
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
        );
      },
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
