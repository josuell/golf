import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/provider/speed_training_provider.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/issue_model.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/list_tile/correction_list_tile.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:inside_golf_mobile/utils/video_utils.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class IssueDetailsScreen extends StatefulWidget {
  final IssueModel issue;
  const IssueDetailsScreen({
    super.key,
    required this.issue,
  });

  @override
  State<IssueDetailsScreen> createState() => _IssueDetailsScreenState();
}

class _IssueDetailsScreenState extends State<IssueDetailsScreen> {
  late final PodPlayerController controller;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isInitialised = false;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await fetchIssueDetails();
    });
    super.initState();
  }

  Future<void> fetchIssueDetails({bool refetch = false}) async {
    await Provider.of<SpeedTrainingProvider>(context, listen: false)
        .getIssueDetails(issue: widget.issue);
    controller = PodPlayerController(
      playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(
        FormatStringUtils.parseVimeoUrlToID(
          widget.issue.details?.videoUrl ?? "",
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
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<SpeedTrainingProvider>(builder: (context, provider, child) {
      SchedulerBinding.instance.addPostFrameCallback(
        (timeStamp) {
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
                fetchIssueDetails(refetch: true);
              },
              secondaryButtonAction: (ctx) {
                if (widget.issue.details == null) {
                  Navigator.of(context).pop();
                }
              },
            );
          }
        },
      );
      return Scaffold(
        key: _scaffoldKey,
        body: SafeArea(
          child: !provider.isLoading && widget.issue.details != null
              ? Column(
                  children: [
                    CustomAppBar(title: widget.issue.title),
                    const SizedBox(
                      height: 24,
                    ),
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () async {
                          fetchIssueDetails(refetch: true);
                        },
                        color: Colors.white,
                        backgroundColor: ColorsPallete.green60,
                        displacement: 0,
                        edgeOffset: 10,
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
                                                imageUrl: widget.issue.details
                                                        ?.thumbnail ??
                                                    "${ConstantValue.baseUrl}/image/image.png",
                                              ),
                                            ),
                                            const CircularProgressIndicator(
                                              color: Colors.white,
                                            ),
                                          ],
                                        ),
                                      )
                                    : PodVideoPlayer(
                                        controller: controller,
                                        matchVideoAspectRatioToFrame: true,
                                        matchFrameAspectRatioToVideo: true,
                                        videoThumbnail: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: CachedNetworkImageProvider(
                                            widget.issue.details?.thumbnail ??
                                                "${ConstantValue.baseUrl}/image/image.png",
                                          ),
                                        ),
                                      ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.issue.details?.subTitle ?? "",
                                      style: textTheme.displayLarge!.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: ColorsPallete.blue80,
                                      ),
                                    ),
                                    Visibility(
                                      visible: widget.issue.details!
                                          .description!.isNotEmpty,
                                      child: Column(
                                        children: [
                                          const SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            widget.issue.details!.description!,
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
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount: widget
                                            .issue.details?.solutions.length,
                                        itemBuilder: (context, index) {
                                          if ((widget.issue.details == null ||
                                                  widget.issue.details!
                                                      .solutions.isEmpty) &&
                                              !provider.isLoading) {
                                            return const NoDataBloc();
                                          }
                                          return Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 16,
                                            ),
                                            child: CorrectionListTile(
                                              title: widget.issue.details!
                                                  .solutions[index].title,
                                              videoUrl: widget
                                                  .issue
                                                  .details!
                                                  .solutions[index]
                                                  .video
                                                  .videoUrl!,
                                              thumbnail: widget
                                                  .issue
                                                  .details!
                                                  .solutions[index]
                                                  .video
                                                  .thumbnail!,
                                              description: widget.issue.details!
                                                  .solutions[index].description,
                                              onThumbnailClicked: () {
                                                if (isInitialised) {
                                                  controller.pause();
                                                }
                                                VideoUtils.displayVideo(
                                                  context: context,
                                                  videoId: FormatStringUtils
                                                      .parseVimeoUrlToID(
                                                    widget
                                                        .issue
                                                        .details!
                                                        .solutions[index]
                                                        .video
                                                        .videoUrl!,
                                                  ),
                                                  defaultImageUrl: widget
                                                      .issue
                                                      .details!
                                                      .solutions[index]
                                                      .video
                                                      .thumbnail!,
                                                  videoModel: widget
                                                      .issue
                                                      .details!
                                                      .solutions[index]
                                                      .video,
                                                );
                                              },
                                            ),
                                          );
                                        })
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : const Center(
                  child: Loader(),
                ),
        ),
      );
    });
  }
}
