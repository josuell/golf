import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/widgets/tag/selection_tag.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:pod_player/pod_player.dart';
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

  late final PodPlayerController _controller;
  final Map<String, String> headers = {};

  Map<String, String> initVimeoHeadersAutorization() {
    headers['Authorization'] = 'Bearer ${ConstantValue.vimeoCredential}';
    return headers;
  }

  @override
  void initState() {
    initVimeoHeadersAutorization();
    if (widget.videoID!.isNotEmpty) {
      _controller = PodPlayerController(
        playVideoFrom: PlayVideoFrom.vimeoPrivateVideos(
          widget.videoID!,
          formatHint: VideoFormat.ss,
          httpHeaders: headers,
        ),
        podPlayerConfig: const PodPlayerConfig(
          autoPlay: true,
          isLooping: true,
          videoQualityPriority: [1080, 720, 480, 360],
        ),
      )..initialise();
      super.initState();
    }
  }

  @override
  void dispose() {
    if (widget.videoID!.isNotEmpty) {
      _controller.dispose();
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
            PodVideoPlayer(
              controller: _controller,
              matchVideoAspectRatioToFrame: true,
              matchFrameAspectRatioToVideo: true,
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
