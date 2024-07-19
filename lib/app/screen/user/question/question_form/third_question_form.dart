import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class ThirdQuestionForm extends StatefulWidget {
  final String question;
  final Map<String, dynamic> trainingTimeValue;
  final Map<String, dynamic> trainingDay;
  final List<String> trainingTimeResponse;
  final String? videoID;
  const ThirdQuestionForm({
    super.key,
    required this.question,
    required this.trainingTimeValue,
    required this.trainingDay,
    required this.trainingTimeResponse,
    this.videoID = "",
  });

  @override
  State<ThirdQuestionForm> createState() => _ThirdQuestionFormState();
}

class _ThirdQuestionFormState extends State<ThirdQuestionForm> {
  late final PodPlayerController _controller;
  final Map<String, String> headers = {};
  List trainingTimeHome = [];
  Map<String, dynamic> trainingTimeValue = {};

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
          httpHeaders: headers,
        ),
        podPlayerConfig: const PodPlayerConfig(
          autoPlay: true,
          isLooping: true,
          videoQualityPriority: [1080, 720, 480, 360],
        ),
      )..initialise();
    }
    trainingTimeValue.addAll(widget.trainingTimeValue);
    trainingTimeHome.addAll([...widget.trainingTimeValue.values]);
    trainingTimeValue.remove(
      widget.trainingTimeValue.keys.last,
    );
    super.initState();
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
        crossAxisAlignment: CrossAxisAlignment.start,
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
          Text(
            word.atGolf,
            style: textTheme.displayMedium!.copyWith(
              color: ColorsPallete.green50,
              fontWeight: FontWeight.bold,
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            itemCount: userProvider.trainingTimeResponse.length,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, trainingIndex) {
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: LabelWithDropdown(
                  dropdownList: List.generate(
                      trainingTimeValue.length,
                      (valueTimeIndex) =>
                          trainingTimeValue.values.elementAt(valueTimeIndex)),
                  labelText: widget.trainingDay[(userProvider
                      .trainingTimeResponse.keys
                      .elementAt(trainingIndex))],
                  labelIndex: trainingIndex,
                  selectedValue: trainingTimeValue.values.elementAt(
                      (userProvider.trainingTimeResponse.values
                              .elementAt(trainingIndex)) -
                          1),
                  onChange: (dropIndex, labelIndex) {
                    userProvider.setTrainingTimeResponse(
                        labelIndex, (dropIndex + 1));
                  },
                ),
              );
            },
          ),
          const SizedBox(
            height: 20,
          ),
          Text(
            word.inHouse,
            style: textTheme.displayMedium!.copyWith(
              color: ColorsPallete.green50,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          LabelWithDropdown(
            dropdownList: List.generate(trainingTimeHome.length,
                (index) => trainingTimeHome[index].toString()),
            selectedValue:
                trainingTimeHome[(userProvider.trainingTimeHomeResponse["8"]!)],
            autoSelectLastIndex: true,
            onChange: (dropIndex, value) {
              userProvider.setTrainingTimeHomeResponse(dropIndex);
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
