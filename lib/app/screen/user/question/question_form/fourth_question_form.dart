import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/models/question/objectives_model.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/custom_better_player.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class FourthQuestionForm extends StatefulWidget {
  final String question;
  final String? videoUrl;
  const FourthQuestionForm({
    super.key,
    required this.question,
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
            CustomBetterPlayer(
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
            itemCount: userProvider.objectifImprovement.length,
            itemBuilder: (context, sectorIndex) {
              List<ImprovementTypeModel> improvementTypes = userProvider.objectifImprovement[sectorIndex].improvementType!;
              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                child: LabelWithDropdown(
                  key: UniqueKey(),
                  dropdownList: List.generate(
                    improvementTypes.length,
                    (valueIndex) => improvementTypes[valueIndex].value,
                  ),
                  labelText: userProvider.objectifImprovement[sectorIndex].value!,
                  labelIndex: sectorIndex,
                  selectedValue: getSelectedValue(sectorIndex, userProvider),
                  onChange: (dropIndex, labelIndex) {
                    userProvider.setObjectiveImprovementResponse(
                      userProvider.objectifImprovement[sectorIndex].id!,
                      userProvider.objectifImprovement[sectorIndex].improvementType![dropIndex],
                    );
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

  String getSelectedValue(int index, QuestionProvider userProvider) {
    String value = "";
    for (var element in userProvider.objectifImprovement[index].improvementType!) {
      if (element.id == userProvider.objectiveImprovementResponse[index].responseImprovementID) {
        value = element.value;
      }
    }
    return value;
  }
}
