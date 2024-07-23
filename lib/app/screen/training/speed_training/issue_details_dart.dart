import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/provider/speed_training_provider.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/issue_model.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/issue_solution_model.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_details_preview.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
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

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      fetchIssueDetails();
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
    )..initialise();
  }

  @override
  void dispose() {
    if (controller.isInitialised) {
      controller.pause();
      controller.dispose();
    }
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
                  fetchIssueDetails(refetch: true);
                },
                secondaryButtonAction: () {
                  if (widget.issue.details == null) {
                    Navigator.of(context).pop();
                  }
                },
              ),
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
                              PodVideoPlayer(
                                controller: controller,
                                matchVideoAspectRatioToFrame: true,
                                matchFrameAspectRatioToVideo: true,
                                videoThumbnail: DecorationImage(
                                  image: CachedNetworkImageProvider(
                                    widget.issue.details?.thumbnail ??
                                        "${ConstantValue.baseUrl}/image/image.png",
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
                                          color: ColorsPallete.blue80),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      "",
                                      style: textTheme.displayMedium,
                                    ),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    Builder(builder: (context) {
                                      if ((widget.issue.details == null ||
                                              widget.issue.details!.solutions
                                                  .isEmpty) &&
                                          !provider.isLoading) {
                                        return const NoDataBloc();
                                      }
                                      return Column(
                                        children: List.generate(
                                          widget.issue.details?.solutions
                                                  .length ??
                                              0,
                                          (index) => Container(
                                            margin: const EdgeInsets.symmetric(
                                                vertical: 8),
                                            child: correctionContainer(
                                              context: context,
                                              word: word,
                                              textTheme: textTheme,
                                              solution: widget.issue.details!
                                                  .solutions[index],
                                            ),
                                          ),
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

  Widget correctionContainer(
      {required AppLocalizations word,
      required TextTheme textTheme,
      bool canPlay = true,
      required BuildContext context,
      required IssueSolution solution}) {
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
          color: ColorsPallete.blue80, borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: SizedBox(
                  width: 104,
                  height: 104,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: VideoDetailsPreview(
                      videoId: FormatStringUtils.parseVimeoUrlToID(
                        solution.video.videoUrl!,
                      ),
                      video: solution.video,
                      defaultImageUrl: solution.video.thumbnail!,
                      canDisplayToFullScreen: true,
                    ),
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      solution.title,
                      style: textTheme.displayLarge!.copyWith(
                          fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: List.generate(
                        solution.description.length,
                        (index) => Text(
                          "·\t\t${solution.description[index]}",
                          overflow: TextOverflow.clip,
                          style: textTheme.displaySmall!
                              .copyWith(color: Colors.white),
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconTextButton(
                height: 26,
                iconHeight: 14,
                isRounded: false,
                isWidthExpanded: false,
                backgroundColor: Colors.transparent,
                icon: SvgPicture.asset(
                  AppIconAssets.whiteCalendar,
                  fit: BoxFit.cover,
                  width: 12,
                  height: 12,
                ),
                isUpperCase: false,
                isExpanded: false,
                textAlign: TextAlign.start,
                alignment: MainAxisAlignment.start,
                text: word.addToMyPlan,
                fontWeight: FontWeight.normal,
                style: textTheme.displaySmall!
                    .copyWith(fontSize: MediaQuery.sizeOf(context).width / 35),
                onPressed: () {},
                padding: const EdgeInsets.symmetric(horizontal: 4),
              ),
              IconTextButton(
                height: 26,
                iconHeight: 12,
                isRounded: false,
                isWidthExpanded: false,
                icon: SvgPicture.asset(
                  AppIconAssets.starIcon2,
                  width: 12,
                  height: 12,
                  fit: BoxFit.cover,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 4),
                fontWeight: FontWeight.normal,
                isUpperCase: false,
                isExpanded: false,
                textAlign: TextAlign.start,
                alignment: MainAxisAlignment.end,
                text: word.addToFavorites,
                style: textTheme.displaySmall!
                    .copyWith(fontSize: MediaQuery.sizeOf(context).width / 35),
                backgroundColor: Colors.transparent,
                onPressed: () {},
              )
            ],
          )
        ],
      ),
    );
  }
}
