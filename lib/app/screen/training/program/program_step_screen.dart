import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_plan_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/step_video_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/training_sheet.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/coach_container.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class ProgramStepScreen extends StatefulWidget {
  final ProgramPlanModel completeProgramNstep;

  const ProgramStepScreen({
    super.key,
    required this.completeProgramNstep,
  });

  @override
  State<ProgramStepScreen> createState() => _ProgramStepScreenState();
}

class _ProgramStepScreenState extends State<ProgramStepScreen> {
  bool onError = false;
  Map<String, String> headers = {};
  late PodPlayerController playerController;

  @override
  void initState() {
    initVimeoHeadersAutorization();
    initVideoPlayer();
    print("coach: ${widget.completeProgramNstep.coaches}");
    super.initState();
  }

  String formatDuration(int milliseconds) {
    int totalMinutes = (milliseconds / 60000).round();
    int totalHours = totalMinutes ~/ 60;
    if (totalHours > 0) {
      return '$totalHours h';
    }
    return "$totalMinutes min";
  }

  int calculateTotalDuration(List<StepVideoModel> videos) {
    int totalDuration = 0;
    for (var video in videos) {
      totalDuration += video.duration;
    }
    return totalDuration;
  }

  void initVimeoHeadersAutorization() {
    headers['Authorization'] = 'Bearer ${ConstantValue.vimeoCredential}';
  }

  initVideoPlayer() {
    // if (widget.completeProgramNstep.videos.isNotEmpty) {
    //   for (var video in widget.completeProgramNstep.videos) {
    //     _playerController = PodPlayerController(
    //         playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(video.videoUrl,
    //             httpHeaders: headers),
    //         podPlayerConfig: const PodPlayerConfig(
    //             autoPlay: false, videoQualityPriority: [1080, 720, 480, 360]))
    //       ..initialise();
    //   }
    // }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    String formattedDuration = formatDuration(
        calculateTotalDuration(widget.completeProgramNstep.videos));

    return Consumer<ProgramProvider>(builder: (context, provider, child) {
      return Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(bottom: 70),
          child: ListView(
            children: [
              Column(
                children: [
                  SizedBox(
                    height: 177,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CustomCachedImage(
                            imageUrl: widget.completeProgramNstep.imageUrl),
                        Positioned.fill(
                          child: Center(
                            child: CustomAppBar(
                              title: widget.completeProgramNstep.name,
                              isWhite: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.completeProgramNstep.stepPlanDescription,
                          overflow: TextOverflow.clip,
                          style: textTheme.displayMedium!
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: ColorsPallete.blue),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                      child: CoachContainer(
                                    coaches:
                                        widget.completeProgramNstep.coaches!,
                                  )),
                                  verticalDivider(),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Text(
                                    "Leçons : ${widget.completeProgramNstep.videos.length}",
                                    style: textTheme.displayLarge!.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  verticalDivider(),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  SvgPicture.asset(
                                    AppIconAssets.browserIcon,
                                    height: 15,
                                    width: 17,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Text(
                                    formattedDuration,
                                    style: textTheme.displayLarge!.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(word.realize,
                                      style: textTheme.displayLarge),
                                  Expanded(
                                      child: Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        "50%",
                                        style:
                                            textTheme.displayMedium!.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: ColorsPallete.orange60,
                                        ),
                                      ),
                                      LinearPercentIndicator(
                                        lineHeight: 15,
                                        backgroundColor: Colors.white,
                                        percent: 0.5,
                                        barRadius: const Radius.circular(8),
                                        progressColor: ColorsPallete.orange60,
                                      )
                                    ],
                                  )),
                                  Text(word.realize2,
                                      style: textTheme.displayLarge),
                                ],
                              )
                            ],
                          ),
                        ),
                        Column(
                          children: List.generate(
                            widget.completeProgramNstep.videos.length,
                            (index) => Container(
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              child: lessonContainer(
                                textTheme: textTheme,
                                word: word,
                                videoLessonData:
                                    widget.completeProgramNstep.videos[index],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget verticalDivider() {
    return Container(
      height: 20,
      width: 1,
      color: ColorsPallete.blue80,
    );
  }

  Widget lessonContainer(
      {required TextTheme textTheme,
      required AppLocalizations word,
      required StepVideoModel videoLessonData}) {
    var provider = Provider.of<ProgramProvider>(context, listen: false);
    return SizedBox(
      height: 104,
      child: Row(
        children: [
          SizedBox(
              width: 104,
              height: 104,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: VideoWidget(
                  defaultImageUrl: videoLessonData.thumbnail,
                  videoUuid: videoLessonData.uuid,
                  videoId: FormatStringUtils.parseVimeoUrlToID(
                      videoLessonData.videoUrl),
                  isLocked: false,
                  canDisplayToFullScreen: true,
                  lockIconSize: 25,
                ),
              )),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Compétences de l'étape 1",
                    style: textTheme.displayMedium!
                        .copyWith(fontWeight: FontWeight.bold),
                    overflow: TextOverflow.clip,
                  ),
                  Row(
                    children: [
                      Expanded(
                          child: Row(
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: 30,
                                child: Checkbox(
                                  value: true,
                                  onChanged: (value) {},
                                  activeColor: ColorsPallete.green60,
                                ),
                              ),
                              Text(
                                word.view,
                                style: textTheme.displaySmall,
                              ),
                            ],
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: 30,
                                child: Checkbox(
                                  value: videoLessonData.isCompleted,
                                  onChanged: (value) async {
                                    var res = await provider.patchVideoStep(
                                        videoLessonData.uuid as StepVideoModel);
                                    print('value video: $res');
                                  },
                                  activeColor: ColorsPallete.green60,
                                ),
                              ),
                              Text(
                                word.acquired,
                                style: textTheme.displaySmall,
                              ),
                            ],
                          ),
                        ],
                      )),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(
                            width: 70,
                            child: IconTextButton(
                              backgroundColor: Colors.transparent,
                              foregroundColor: ColorsPallete.grey60,
                              iconHeight: 15,
                              icon: Image.asset(
                                AppIconAssets.eyeIcon,
                                fit: BoxFit.cover,
                              ),
                              isUpperCase: false,
                              isExpanded: false,
                              textAlign: TextAlign.start,
                              alignment: MainAxisAlignment.start,
                              text: word.form,
                              overflow: TextOverflow.clip,
                              style: textTheme.displaySmall!.copyWith(
                                  fontSize:
                                      MediaQuery.sizeOf(context).width / 35),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      contentPadding: EdgeInsets.zero,
                                      insetPadding: const EdgeInsets.symmetric(
                                        horizontal: 0,
                                        vertical: 10,
                                      ),
                                      content: const TrainingSheet(),
                                    );
                                  },
                                );
                              },
                              padding: EdgeInsets.zero,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: IconTextButton(
                            backgroundColor: Colors.transparent,
                            foregroundColor: ColorsPallete.grey60,
                            icon: Image.asset(
                              AppIconAssets.calendarIcon,
                              fit: BoxFit.cover,
                              width: 12,
                              height: 12,
                            ),
                            isUpperCase: false,
                            isExpanded: false,
                            textAlign: TextAlign.start,
                            alignment: MainAxisAlignment.start,
                            text: word.addToMyPlan,
                            overflow: TextOverflow.clip,
                            style: textTheme.displaySmall!.copyWith(
                                fontSize:
                                    MediaQuery.sizeOf(context).width / 35),
                            onPressed: () {},
                            padding: EdgeInsets.zero,
                          ),
                        ),
                        IconTextButton(
                          width: 75,
                          backgroundColor: Colors.transparent,
                          foregroundColor: ColorsPallete.grey60,
                          icon: SvgPicture.asset(
                            AppIconAssets.starIcon,
                            fit: BoxFit.cover,
                            width: 12,
                            height: 12,
                          ),
                          isUpperCase: false,
                          isExpanded: false,
                          textAlign: TextAlign.start,
                          alignment: MainAxisAlignment.start,
                          text: "Favoris",
                          style: textTheme.displaySmall!.copyWith(
                              fontSize: MediaQuery.sizeOf(context).width / 35),
                          onPressed: () {},
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
