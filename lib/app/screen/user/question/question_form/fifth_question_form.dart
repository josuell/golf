import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/tag_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widgets/tag/selection_tag.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class FifthQuestionForm extends StatefulWidget {
  final String question;
  final Map<String, dynamic> improvementTechnic;
  final Map<String, dynamic> improvementPhysic;
  final List<int> improvementPhysicValue;
  final Map<String, dynamic> improvementTactic;
  final Map<String, dynamic> improvementMental;
  final String? videoID;

  const FifthQuestionForm({
    super.key,
    required this.question,
    required this.improvementTechnic,
    required this.improvementPhysic,
    required this.improvementPhysicValue,
    required this.improvementTactic,
    required this.improvementMental,
    this.videoID = "",
  });

  @override
  State<FifthQuestionForm> createState() => _FifthQuestionFormState();
}

class _FifthQuestionFormState extends State<FifthQuestionForm> {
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
        playVideoFrom: PlayVideoFrom.vimeo(
          widget.videoID!,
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                word.technical,
                style: textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GridView.builder(
                itemCount: widget.improvementTechnic.length,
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
                    isSelected:
                        userProvider.technicResponse.contains(index + 1),
                    onTap: () {
                      userProvider.setTechnicResponse(index + 1);
                    },
                    text: widget.improvementTechnic.values.elementAt(index),
                  );
                },
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                word.physical,
                style: textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    word.improvementPhysicDescription(
                        1, widget.improvementPhysicValue.length),
                    style: textTheme.displaySmall!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: ColorsPallete.grey80,
                    ),
                  ),
                  Text(
                    word.improvementPhysicDescriptionExp,
                    style: textTheme.displayMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 8,
                      color: ColorsPallete.grey70,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: widget.improvementPhysic.length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, impPhysicIndex) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    child: TagWithDropdown(
                      dropdownList: List.generate(
                        widget.improvementPhysicValue.length,
                        (impValuePhysicIndex) =>
                            (impValuePhysicIndex + 1).toString(),
                      ),
                      tagText: widget.improvementPhysic.values
                          .elementAt(impPhysicIndex),
                      tagIndex: impPhysicIndex,
                      selectedValue: userProvider.physicResponse.values
                          .elementAt(impPhysicIndex)
                          .toString(),
                      preffixText: "/${widget.improvementPhysicValue.length}",
                      onCallback: (dropIndex, tagIndex) {
                        userProvider.setPhysicResponse(
                            tagIndex, (dropIndex + 1));
                      },
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                word.tactical,
                style: textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GridView.builder(
                itemCount: widget.improvementTactic.length,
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
                    isSelected: userProvider.tacticResponse.contains(index + 1),
                    onTap: () {
                      userProvider.setTacticResponse(index + 1);
                    },
                    text: widget.improvementTactic.values.elementAt(index),
                  );
                },
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                word.mental,
                style: textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GridView.builder(
                itemCount: widget.improvementMental.length,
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
                    isSelected: userProvider.mentalResponse.contains(index + 1),
                    onTap: () {
                      userProvider.setMentalResponse(index + 1);
                    },
                    text: widget.improvementMental.values.elementAt(index),
                  );
                },
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      );
    });
  }
}
