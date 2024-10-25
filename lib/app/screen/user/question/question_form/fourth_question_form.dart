import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class FourthQuestionForm extends StatefulWidget {
  final String question;
  final Map<String, dynamic> gameSectorImprovement;
  final Map<String, dynamic> gameSectorImprovementValue;
  final String? videoUrl;
  const FourthQuestionForm({
    super.key,
    required this.question,
    required this.gameSectorImprovement,
    required this.gameSectorImprovementValue,
    this.videoUrl = "",
  });

  @override
  State<FourthQuestionForm> createState() => _FourthQuestionFormState();
}

class _FourthQuestionFormState extends State<FourthQuestionForm> {
  late BetterPlayerController _betterPlayerController;

  @override
  void initState() {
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
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: userProvider.gameSectorResponse.length,
            itemBuilder: (context, sectorIndex) {
              print(sectorIndex);
              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                child: LabelWithDropdown(
                  dropdownList: List.generate(
                      widget.gameSectorImprovementValue.length,
                      (valueIndex) => widget.gameSectorImprovementValue.values
                          .elementAt(valueIndex)),
                  labelText: widget.gameSectorImprovement.values
                      .elementAt(sectorIndex),
                  labelIndex: sectorIndex,
                  selectedValue: widget.gameSectorImprovementValue.values
                      .elementAt((userProvider.gameSectorResponse.values
                              .elementAt(sectorIndex)) -
                          1),
                  onChange: (dropIndex, labelIndex) {
                    userProvider.setGameSectorResponse(
                        labelIndex, (dropIndex + 1));
                  },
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
