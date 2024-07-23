import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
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
import 'package:inside_golf_mobile/app/widgets/button/custom_column_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class ProgramDetailsScreen extends StatefulWidget {
  final String subProgramTitle;
  final int subProgramID;
  final String subProgramUuid;
  const ProgramDetailsScreen({
    super.key,
    required this.subProgramTitle,
    required this.subProgramID,
    required this.subProgramUuid,
  });

  @override
  State<ProgramDetailsScreen> createState() => _ProgramDetailsScreenState();
}

class _ProgramDetailsScreenState extends State<ProgramDetailsScreen> {
  bool isPushed = false;
  late final PodPlayerController controller;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isInitialised = false;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      Provider.of<HelperProvider>(context, listen: false).resetRedirection(
        isRedirected: false,
      );
      await fetchDetails();
    });
    super.initState();
  }

  Future<void> fetchDetails({bool refetch = false}) async {
    var provider = Provider.of<ProgramProvider>(context, listen: false);
    await provider.getSubProgramDetails(widget.subProgramUuid);
    controller = PodPlayerController(
      playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(
        FormatStringUtils.parseVimeoUrlToID(
          provider.subProgramDetails!.video!.videoUrl!,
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
    await controller.initialise().then((value) {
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

  int? maxLines = 6;
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer2<ProgramProvider, HelperProvider>(
        builder: (context, programProvider, helperProvider, _) {
      SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
        if (programProvider.hasError) {
          programProvider.setErrorValue(hasError: false);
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
                fetchDetails(refetch: true);
              },
              secondaryButtonAction: () {
                if (programProvider.subProgramDetails == null) {
                  Navigator.of(context).pop();
                }
              },
            ),
          );
        }
      });
      return Scaffold(
        key: _scaffoldKey,
        body: SafeArea(
          child: ((!programProvider.isLoading) &&
                  (programProvider.subProgramDetails != null))
              ? Column(
                  children: [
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
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Visibility(
                                      visible: programProvider
                                          .subProgramDetails!
                                          .video!
                                          .videoUrl!
                                          .isNotEmpty,
                                      child: Stack(
                                        alignment: Alignment.center,
                                        // fit: StackFit.expand,
                                        children: [
                                          AspectRatio(
                                            aspectRatio: 16 / 9,
                                            child: isInitialised
                                                ? PodVideoPlayer(
                                                    controller: controller,
                                                    matchVideoAspectRatioToFrame:
                                                        true,
                                                    matchFrameAspectRatioToVideo:
                                                        true,
                                                    videoThumbnail:
                                                        DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image:
                                                          CachedNetworkImageProvider(
                                                        programProvider
                                                                .subProgramDetails!
                                                                .video!
                                                                .thumbnail ??
                                                            "${ConstantValue.baseUrl}/image/image.png",
                                                      ),
                                                    ),
                                                  )
                                                : Container(
                                                    color: Colors.black,
                                                    child: Stack(
                                                      alignment:
                                                          Alignment.center,
                                                      children: [
                                                        Positioned.fill(
                                                          child:
                                                              CustomCachedImage(
                                                            imageUrl: programProvider
                                                                    .subProgramDetails!
                                                                    .video!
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
                                          ),
                                          Positioned(
                                            top: 0,
                                            child: Container(
                                              padding: const EdgeInsets.only(
                                                  top: 30),
                                              width: MediaQuery.of(context)
                                                  .size
                                                  .width,
                                              child: CustomAppBar(
                                                isWhite: true,
                                                title: widget.subProgramTitle[0]
                                                        .toUpperCase() +
                                                    widget.subProgramTitle
                                                        .substring(1)
                                                        .toLowerCase(),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Visibility(
                                      visible: programProvider
                                          .subProgramDetails!
                                          .video!
                                          .videoUrl!
                                          .isEmpty,
                                      child: CustomAppBar(
                                        isWhite: false,
                                        title: widget.subProgramTitle[0]
                                                .toUpperCase() +
                                            widget.subProgramTitle
                                                .substring(1)
                                                .toLowerCase(),
                                      ),
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              "${word.welcome2} ${widget.subProgramTitle}",
                                              overflow: TextOverflow.clip,
                                              style: textTheme.titleSmall!
                                                  .copyWith(
                                                fontSize: 24,
                                                overflow: TextOverflow.clip,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 20,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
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
                                                  style: textTheme
                                                      .displayMedium!
                                                      .copyWith(
                                                    color: ColorsPallete.blue80,
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                onPressed: () {
                                                  String title =
                                                      widget.subProgramTitle;
                                                  int id = widget.subProgramID;
                                                  String url =
                                                      "${ConstantValue.baseUrl}/share?program_title=$title&&program_id=$id";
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
                                      LayoutBuilder(
                                          builder: (context, constaints) {
                                        var text = programProvider
                                            .subProgramDetails!.description!;
                                        var textSpan = TextSpan(
                                          text: text,
                                          style:
                                              textTheme.displaySmall!.copyWith(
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

                                        var lineMetrics =
                                            textPainter.computeLineMetrics();
                                        int lineCount = lineMetrics.length;
                                        return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              text,
                                              style: textTheme.displaySmall!
                                                  .copyWith(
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
                                                  maxLines == null
                                                      ? word.seeLess
                                                      : word.seeMore,
                                                  style: textTheme
                                                      .displayMedium!
                                                      .copyWith(
                                                    decoration: TextDecoration
                                                        .underline,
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
                                        width:
                                            MediaQuery.of(context).size.width,
                                        decoration: BoxDecoration(
                                            color: ColorsPallete.blue80,
                                            borderRadius:
                                                BorderRadius.circular(16)),
                                        padding: const EdgeInsets.all(20),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              word.informations.toUpperCase(),
                                              style: textTheme.titleSmall!
                                                  .copyWith(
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
                                                style: textTheme.displayMedium!
                                                    .copyWith(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              ending: Text(
                                                programProvider
                                                        .subProgramDetails
                                                        ?.objectif ??
                                                    "",
                                                style: textTheme.displayMedium!
                                                    .copyWith(
                                                  color: ColorsPallete.grey10,
                                                  fontSize: 14,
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
                                                style: textTheme.displayMedium!
                                                    .copyWith(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              ending: Text(
                                                programProvider
                                                        .subProgramDetails
                                                        ?.playerLevel ??
                                                    "",
                                                style: textTheme.displayMedium!
                                                    .copyWith(
                                                  color: ColorsPallete.grey10,
                                                  fontSize: 14,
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
                                                style: textTheme.displayMedium!
                                                    .copyWith(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              ending: Text(
                                                programProvider
                                                        .subProgramDetails
                                                        ?.duration ??
                                                    "",
                                                style: textTheme.displayMedium!
                                                    .copyWith(
                                                  color: ColorsPallete.grey10,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            Text(
                                              word.needs,
                                              style: textTheme.displayMedium!
                                                  .copyWith(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 10,
                                            ),
                                            Visibility(
                                              visible: programProvider
                                                      .subProgramDetails!
                                                      .needsAndMaterials !=
                                                  null,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: List.generate(
                                                  programProvider
                                                      .subProgramDetails!
                                                      .needsAndMaterials!
                                                      .length,
                                                  (index) => Text(
                                                    "•\t\t ${programProvider.subProgramDetails!.needsAndMaterials![index]}",
                                                    style: textTheme
                                                        .displayMedium!
                                                        .copyWith(
                                                      color:
                                                          ColorsPallete.grey10,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Visibility(
                                              visible: programProvider
                                                  .subProgramDetails!
                                                  .coachs!
                                                  .isNotEmpty,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  const SizedBox(
                                                    height: 32,
                                                  ),
                                                  Text(
                                                    word.coachs.toUpperCase(),
                                                    style: textTheme.titleSmall!
                                                        .copyWith(
                                                            color:
                                                                Colors.white),
                                                  ),
                                                  const SizedBox(
                                                    height: 16,
                                                  ),
                                                  SizedBox(
                                                    height: 60,
                                                    child: ListView.builder(
                                                      scrollDirection:
                                                          Axis.horizontal,
                                                      itemCount: programProvider
                                                          .subProgramDetails!
                                                          .coachs!
                                                          .length,
                                                      itemBuilder:
                                                          (context, index) {
                                                        var coach = programProvider
                                                            .subProgramDetails!
                                                            .coachs![index];
                                                        return Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            NetworkCircleAvatar(
                                                              borderColor: Colors
                                                                  .transparent,
                                                              imageUrl: coach
                                                                  .imageUrl,
                                                            ),
                                                            Text(
                                                              coach.firstname!,
                                                              style: textTheme
                                                                  .displayMedium!
                                                                  .copyWith(
                                                                color: Colors
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                              ),
                                                            )
                                                          ],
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
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    ExpandedBottomBar(
                      iconSize: 25,
                      iconColor: ColorsPallete.blue70,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomTextButton(
                            text: word.viewFullProgram,
                            onPressed: () {
                              setState(() {
                                isPushed = true;
                              });

                              if (isInitialised) {
                                controller.pause();
                                controller.dispose();
                              }
                              Provider.of<HelperProvider>(context,
                                      listen: false)
                                  .resetRedirection();
                              pushWithNavBar(
                                context,
                                MaterialPageRoute(
                                  maintainState: false,
                                  builder: (_) {
                                    return CompleteProgram(
                                      subProgramTitle: widget.subProgramTitle,
                                      subProgramDetails:
                                          programProvider.subProgramDetails!,
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                          Visibility(
                            visible:
                                !programProvider.subProgramDetails!.isEnabled!,
                            child: Column(
                              children: [
                                const SizedBox(
                                  height: 16,
                                ),
                                CustomTextButton(
                                  text: word.buyProgram,
                                  backgroundColor: ColorsPallete.blue80,
                                  onPressed: () {
                                    if (isInitialised) {
                                      controller.pause();
                                      controller.dispose();
                                    }
                                    Provider.of<HelperProvider>(
                                      context,
                                      listen: false,
                                    ).resetRedirection();
                                    pushWithNavBar(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) {
                                          return PurchaseScreen(
                                            isOffer: false,
                                            offerModel: programProvider
                                                .subProgramDetails!.offer!,
                                            imageUrl: programProvider
                                                .subProgramDetails!.imageUrl!,
                                            subProgramDetails: programProvider
                                                .subProgramDetails,
                                            title: widget.subProgramTitle,
                                          );
                                        },
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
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
