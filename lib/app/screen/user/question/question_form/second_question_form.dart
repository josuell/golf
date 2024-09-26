import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/widgets/tag/selection_tag.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class SecondQuestionForm extends StatefulWidget {
  final String question;
  final Map<String, dynamic> trainingDayTime;
  final String? videoID;
  const SecondQuestionForm({
    super.key,
    required this.question,
    required this.trainingDayTime,
    this.videoID = "",
  });

  @override
  State<SecondQuestionForm> createState() => _SecondQuestionFormState();
}

class _SecondQuestionFormState extends State<SecondQuestionForm> {
  bool isValidate = false;

  late BetterPlayerController _betterPlayerController;

  @override
  void initState() {
    super.initState();
    if (widget.videoID!.isNotEmpty) {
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
  }

  @override
  void dispose() {
    if (widget.videoID!.isNotEmpty) {
      _betterPlayerController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<QuestionProvider>(builder: (context, userProvider, _) {
      return Column(
        children: [
          if (widget.videoID!.isNotEmpty) ...[
            BetterPlayer(
              controller: _betterPlayerController,
            ),
          ],
          Visibility(
            visible: widget.videoID!.isNotEmpty,
            child: const SizedBox(
              height: 16,
            ),
          ),
          Text(
            widget.question,
            textAlign: TextAlign.center,
            style: textTheme.displayMedium!.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            word.questionRequired,
            style: textTheme.displayMedium!.copyWith(
              color: ColorsPallete.blue80,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          ListView.builder(
            itemCount: widget.trainingDayTime.length - 1,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                child: SelectionTag(
                  isSelected: userProvider.trainingDayResponse
                      .contains(widget.trainingDayTime.keys.elementAt(index)),
                  onTap: () {
                    userProvider.setTrainingDayResponse((index + 1).toString());
                  },
                  text: widget.trainingDayTime.values.elementAt(index),
                ),
              );
            },
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      );
    });
  }
}
