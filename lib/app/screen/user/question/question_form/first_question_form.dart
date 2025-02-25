import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/models/question/objectives_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/custom_better_player.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widgets/tag/selection_tag.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class FirstQuestionForm extends StatefulWidget {
  final String question;
  final List<QuestionObjectivesModel> objectives;
  final List<double> hcp;
  final String? videoUrl;
  const FirstQuestionForm({
    super.key,
    required this.question,
    required this.objectives,
    required this.hcp,
    this.videoUrl = "",
  });

  @override
  State<FirstQuestionForm> createState() => _FirstQuestionFormState();
}

class _FirstQuestionFormState extends State<FirstQuestionForm> {
  int? selectionIndex;
  bool isValidate = false;
  Map<String, dynamic>? data = {};
  double hcp = 0;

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
        //   key: widget.videoUrl!,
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
            style: textTheme.displaySmall!.copyWith(
              color: ColorsPallete.blue80,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          GridView.builder(
            itemCount: widget.objectives.length.isOdd ? widget.objectives.length - 1 : widget.objectives.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 20,
              mainAxisExtent: 55,
            ),
            itemBuilder: (context, index) {
              return SelectionTag(
                isSelected: userProvider.objectifResponse == widget.objectives[index].id,
                onTap: () {
                  userProvider.setObjectifResponse(widget.objectives[index].id, widget.objectives[index].improvement);
                },
                text: widget.objectives[index].value,
              );
            },
          ),
          const SizedBox(
            height: 20,
          ),
          Visibility(
            visible: widget.objectives.length.isOdd,
            child: SelectionTag(
              isSelected: userProvider.objectifResponse == widget.objectives.last.id,
              onTap: () {
                userProvider.setObjectifResponse(widget.objectives.last.id, widget.objectives.last.improvement);
              },
              text: widget.objectives.last.value,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          const Divider(
            color: ColorsPallete.gray,
          ),
          const SizedBox(
            height: 20,
          ),
          LabelWithDropdown(
            dropdownList: List.generate(widget.hcp.length, (index) => "${widget.hcp[index]} HPC"),
            labelText: word.question1Index,
            selectedValue: "${userProvider.hcpResponse.toString()} HPC",
            onChange: (dropIndex, value) {
              userProvider.setHcpResponse(widget.hcp[dropIndex]);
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
