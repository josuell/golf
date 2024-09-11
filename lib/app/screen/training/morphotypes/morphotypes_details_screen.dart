import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/provider/morphotypes_provider.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/morphotype_metadata_model.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/trajectory_model.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:pod_player/pod_player.dart';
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
  late final PodPlayerController controller;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isInitialised = false;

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
    controller = PodPlayerController(
      playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(
        FormatStringUtils.parseVimeoUrlToID(
          widget.trajectory.details?.video?.videoUrl ?? "",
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
                                                imageUrl: widget
                                                        .trajectory
                                                        .details
                                                        ?.video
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
                                          image: CachedNetworkImageProvider(
                                            widget.trajectory.details?.video
                                                    ?.thumbnail ??
                                                "${ConstantValue.baseUrl}/image/image.png",
                                          ),
                                        ),
                                      ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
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
                                          onPressed: () {},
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
                                          icon: SvgPicture.asset(
                                            AppIconAssets.starIcon2,
                                            fit: BoxFit.cover,
                                          ),
                                          padding: EdgeInsets.zero,
                                          isUpperCase: false,
                                          isExpanded: false,
                                          textAlign: TextAlign.end,
                                          alignment: MainAxisAlignment.end,
                                          text: word.addToFavorites,
                                          fontWeight: FontWeight.normal,
                                          textStyle: textTheme.displaySmall!,
                                          backgroundColor: Colors.transparent,
                                          onPressed: () {},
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
                                      padding: const EdgeInsets.symmetric(horizontal: 2),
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
                                                    color: ColorsPallete.green60,
                                                    size: 12,
                                                  ),
                                                  const SizedBox(
                                                    width: 8,
                                                  ),
                                                  Text(
                                                    "${metadata.title} :",
                                                    style: textTheme.displayLarge!
                                                        .copyWith(
                                                      color: Colors.white,
                                                      fontWeight: FontWeight.bold,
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
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      child: Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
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
                                            style:
                                                textTheme.displayLarge!.copyWith(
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
                                        ],),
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
