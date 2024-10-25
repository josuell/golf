import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

class ThirdQuestionForm extends StatefulWidget {
  final String question;
  final Map<String, dynamic> trainingTimeValue;
  final Map<String, dynamic> trainingDay;
  final List<String> trainingTimeResponse;
  final String? videoUrl;
  const ThirdQuestionForm({
    super.key,
    required this.question,
    required this.trainingTimeValue,
    required this.trainingDay,
    required this.trainingTimeResponse,
    this.videoUrl = "",
  });

  @override
  State<ThirdQuestionForm> createState() => _ThirdQuestionFormState();
}

class _ThirdQuestionFormState extends State<ThirdQuestionForm> {
  late BetterPlayerController _betterPlayerController;
  List trainingTimeHome = [];
  Map<String, dynamic> trainingTimeValue = {};

  @override
  void initState() {
    trainingTimeValue.addAll(widget.trainingTimeValue);
    trainingTimeHome.addAll([...widget.trainingTimeValue.values]);
    trainingTimeValue.remove(
      widget.trainingTimeValue.keys.last,
    );
    super.initState();
    if (widget.videoUrl!.isNotEmpty) {
      BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
        BetterPlayerDataSourceType.network,
        widget.videoUrl!,
        videoFormat: BetterPlayerVideoFormat.hls,
        // cacheConfiguration: BetterPlayerCacheConfiguration(
        //   useCache: true,
        //   preCacheSize: 10 * 1024 * 1024,
        //   maxCacheSize: 10 * 1024 * 1024,
        //   maxCacheFileSize: 10 * 1024 * 1024,

        //   ///Android only option to use cached video between app sessions
        //   key: widget.videoUrl,
        // ),
      );
      _betterPlayerController = BetterPlayerController(
        const BetterPlayerConfiguration(
          autoPlay: true,
          autoDetectFullscreenDeviceOrientation: true,
          autoDetectFullscreenAspectRatio: true,
          deviceOrientationsAfterFullScreen: [
            DeviceOrientation.portraitUp,
            DeviceOrientation.portraitDown,
          ],
          deviceOrientationsOnFullScreen: [
            DeviceOrientation.landscapeLeft,
            DeviceOrientation.landscapeRight,
          ],
        ),
        betterPlayerDataSource: betterPlayerDataSource,
      );
      _betterPlayerController.setOverriddenFit(BoxFit.contain);
      _betterPlayerController.setBetterPlayerControlsConfiguration(
        const BetterPlayerControlsConfiguration(
          enableQualities: true,
          playerTheme: BetterPlayerTheme.material,
          enablePip: false,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;

    return Consumer<QuestionProvider>(builder: (context, userProvider, _) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.videoUrl!.isNotEmpty) ...[
            BetterPlayer(
              controller: _betterPlayerController,
            ),
          ],
          Visibility(
            visible: widget.videoUrl!.isNotEmpty,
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
            textAlign: TextAlign.center,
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
