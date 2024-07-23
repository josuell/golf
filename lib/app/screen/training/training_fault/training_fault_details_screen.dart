import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/provider/training_fault_provider.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_model.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/details.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:pod_player/pod_player.dart';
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
  late final PodPlayerController _controller;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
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
    _controller = PodPlayerController(
      playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(
        FormatStringUtils.parseVimeoUrlToID(
          provider.trainingFaultDetails.videoUrl!,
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
    )..initialise();
  }

  @override
  void dispose() {
    if (_controller.isInitialised) {
      _controller.pause();
      _controller.dispose();
    }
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
              showDialog(
                context: context,
                builder: (_) => MessageDialog(
                  text: word.errorOnLoadingPrograms,
                  dialogType: DialogType.error,
                  primaryButtonText: word.yes,
                  primaryButtonColor: ColorsPallete.green60,
                  secondaryButtonText: word.no,
                  autoCloseOnPrimaryButtonClicked: true,
                  autoCloseOnSencondButtonClicked: true,
                  primaryButtonAction: () {
                    getFaultDetails();
                  },
                ),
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
                              PodVideoPlayer(
                                controller: _controller,
                                matchVideoAspectRatioToFrame: true,
                                matchFrameAspectRatioToVideo: true,
                                videoThumbnail: DecorationImage(
                                  image: CachedNetworkImageProvider(
                                    provider.trainingFaultDetails.thumbnail ??
                                        "${ConstantValue.baseUrl}/image/image.png",
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 24,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      provider.trainingFaultDetails.subTitle ??
                                          "",
                                      style: textTheme.displayLarge!.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: ColorsPallete.blue80,
                                      ),
                                    ),
                                    Text(
                                      provider.trainingFaultDetails
                                              .description ??
                                          "",
                                      style: textTheme.displayMedium,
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
                                    margin: const EdgeInsets.only(bottom: 16),
                                    child: Details(
                                      video: solution.video,
                                      subTitle: provider
                                              .trainingFaultDetails.subTitle ??
                                          "",
                                      solutionTitle: solution.title,
                                      solutionUuid: solution.uuid,
                                      solutionDescription: solution.description,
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
