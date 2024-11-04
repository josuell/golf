import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/progression_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/progression/note_model.dart';
import 'package:inside_golf_mobile/app/models/progression/progression_note_model.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/upload_video_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/recorder_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/area_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/string_utils.dart';
import 'package:provider/provider.dart';

class ProgressionNoteScreen extends StatefulWidget {
  final String title;
  final GameSector sector;
  final String imageUrl;
  const ProgressionNoteScreen({
    super.key,
    required this.title,
    required this.sector,
    required this.imageUrl,
  });

  @override
  State<ProgressionNoteScreen> createState() => _ProgressionNoteScreenState();
}

class _ProgressionNoteScreenState extends State<ProgressionNoteScreen> {
  ProgressionNoteModel? _position = ProgressionNoteModel(
    noteType: ProgressionNoteType.position,
    details: NoteModel(
      advices: [],
      audios: [],
      videos: [],
    ),
  );
  ProgressionNoteModel? _movement = ProgressionNoteModel(
    noteType: ProgressionNoteType.movement,
    details: NoteModel(
      advices: [],
      audios: [],
      videos: [],
    ),
  );
  ProgressionNoteModel? _exercise = ProgressionNoteModel(
    noteType: ProgressionNoteType.exerciseAndDrill,
    details: NoteModel(
      advices: [],
      audios: [],
      videos: [],
    ),
  );
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await getData();
    });
  }

  Future<void> getData() async {
    var planProvider = Provider.of<PlanProvider>(context, listen: false);
    Future.wait([
      planProvider.getMenuImportList(),
      getNote(),
    ]).then((value) {
      setState(() {
        _isLoading = false;
      });
    }).catchError((value) {
      setState(() {
        _hasError = true;
      });
    });
  }

  Future<void> getNote() async {
    var progressionProvider = Provider.of<ProgressionProvider>(context, listen: false);
    await progressionProvider.getNote(widget.sector).then((value) {
      setState(() {
        for (var element in progressionProvider.progressionNoteList) {
          switch (element.noteType) {
            case ProgressionNoteType.position:
              _position = element;
              break;
            case ProgressionNoteType.movement:
              _movement = element;
              break;
            case ProgressionNoteType.exerciseAndDrill:
              _exercise = element;
              break;
            default:
          }
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Consumer2<PlanProvider, ProgressionProvider>(builder: (context, planProvider, progressionProvider, _) {
        Future.delayed(const Duration(seconds: 3), () {
          if (_hasError || progressionProvider.hasError) {
            progressionProvider.setError(false);
            setState(() {
              _hasError = false;
            });
            DialogUtils.showMessageDialog(
              context,
              text: word.unexpectedError,
              primaryButtonText: AppLocalizations.of(context)!.reload,
              primaryButtonColor: ColorsPallete.blue80,
              secondaryButtonText: AppLocalizations.of(context)!.close,
              dialogType: DialogType.error,
              primaryButtonAction: (context) {
                getData();
              },
            );
          }
        });
        return LoaderWrapper(
          isLoading: progressionProvider.isLoading && !_isLoading,
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: CustomAppBar(title: word.myTrainingNote),
                ),
                _isLoading
                    ? const Expanded(
                        child: Center(
                          child: Loader(),
                        ),
                      )
                    : Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: ColorsPallete.blue,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(
                                            height: 50,
                                            child: Image.asset(
                                              widget.imageUrl,
                                            ),
                                          ),
                                          Text(
                                            StringUtils.gameSectorText(
                                              widget.sector,
                                              word,
                                            ),
                                            style: textTheme.titleSmall,
                                          ),
                                        ],
                                      ),
                                      position(
                                        planProvider,
                                        progressionProvider,
                                        textTheme,
                                        word,
                                      ),
                                      movement(
                                        planProvider,
                                        progressionProvider,
                                        textTheme,
                                        word,
                                      ),
                                      exerciseAndDrill(
                                        planProvider,
                                        progressionProvider,
                                        textTheme,
                                        word,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                            ],
                          ),
                        ),
                      ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget videoImport(
    PlanProvider planProvider,
    ProgressionProvider progression, {
    required List<UnderSubThemeModel> videoData,
    required void Function(List<UnderSubThemeModel> video) onSelectVideo,
    required void Function(UnderSubThemeModel video) onLongPress,
  }) {
    TextStyle textStyle = Theme.of(context).textTheme.displaySmall!.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        );
    List<UnderSubThemeModel> videoList = videoData;
    return GridView(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
      ),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        UploadVideoButton(
          height: 100,
          width: 100,
          iconSized: 20,
          video: videoList.isNotEmpty ? videoList[0] : null,
          textStyle: textStyle,
          menuImportData: planProvider.menuImportList,
          enableThumbnailClicked: true,
          onLongPress: (video) {
            videoList.removeAt(0);
            onLongPress(video!);
          },
          onSelectVideo: (video) {
            if (videoList.isNotEmpty) {
              videoList[0] = video!;
            } else {
              videoList.add(video!);
            }
            onSelectVideo(videoList);
          },
        ),
        UploadVideoButton(
          height: 100,
          width: 100,
          iconSized: 20,
          textStyle: textStyle,
          video: videoList.length >= 2 ? videoList[1] : null,
          enableThumbnailClicked: true,
          menuImportData: planProvider.menuImportList,
          onLongPress: (video) {
            videoList.removeAt(1);
            onLongPress(video!);
          },
          onSelectVideo: (video) {
            if (videoList.length >= 2) {
              videoList[1] = video!;
            } else {
              videoList.add(video!);
            }
            onSelectVideo(videoList);
          },
        ),
        UploadVideoButton(
          height: 100,
          width: 100,
          iconSized: 20,
          textStyle: textStyle,
          video: videoList.length >= 3 ? videoList[2] : null,
          enableThumbnailClicked: true,
          menuImportData: planProvider.menuImportList,
          onLongPress: (video) {
            videoList.removeAt(2);
            onLongPress(video!);
          },
          onSelectVideo: (video) {
            if (videoList.length >= 3) {
              videoList[2] = video!;
            } else {
              videoList.add(video!);
            }
            onSelectVideo(videoList);
          },
        ),
      ],
    );
  }

  Map<String, dynamic> convertToFormData({
    required String key,
    required String audioPath,
  }) {
    Map<String, dynamic> data = {};

    FormData formData = FormData();
    String fileName = audioPath.split("/").last;

    formData.files.add(
      MapEntry(
        key,
        MultipartFile.fromFileSync(
          audioPath,
          filename: fileName,
        ),
      ),
    );

    for (var element in formData.files) {
      data.addAll({element.key: element.value});
    }
    return data;
  }

  Future<void> sendData(Map<String, dynamic> data, ProgressionProvider progressionProvider) async {
    var body = FormData.fromMap(data);
    await progressionProvider.sendNote(body, fetchError: false).then((value) {
      getNote();
    }).catchError((value) {
      DialogUtils.showMessageDialog(
        context,
        text: AppLocalizations.of(context)!.unexpectedError,
        primaryButtonText: AppLocalizations.of(context)!.reload,
        primaryButtonColor: ColorsPallete.blue80,
        secondaryButtonText: AppLocalizations.of(context)!.close,
        dialogType: DialogType.error,
        primaryButtonAction: (context) {
          sendData(data, progressionProvider);
        },
      );
    });
  }

  Widget position(
    PlanProvider planProvider,
    ProgressionProvider progression,
    TextTheme textTheme,
    AppLocalizations word,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 10,
        ),
        const Divider(
          color: ColorsPallete.blue80,
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                "${word.position} :",
                style: textTheme.displayLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: RecorderWithDropdown(
                dropdownList: _position!.details!.audios,
                onDelete: (value) async {
                  await progression.deleteAudioNote(value.uuid!);
                },
                onRecorded: (audioPath) async {
                  Map<String, dynamic> data = {
                    "technicId1": 1,
                    "sectionId1": 1,
                  };

                  data.addAll(
                    convertToFormData(
                      key: "audios1[]",
                      audioPath: audioPath.localPath!,
                    ),
                  );
                  await sendData(data, progression);
                },
              ),
            )
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Column(
          children: [
            AreaTextField(
              label: "Note n°1",
              initialText: _position!.details!.advices.isNotEmpty ? _position!.details!.advices.first : "",
              hintText: "Placeholder",
              onSubmit: (value) async {
                _position!.details!.advices.add(value);
                Map<String, dynamic> data = {
                  "technicId1": 1,
                  "sectionId1": 1,
                  "advices1[]": _position!.details!.advices,
                };
                await sendData(data, progression);
              },
            ),
            const SizedBox(
              height: 16,
            ),
            AreaTextField(
              label: "Note n°2",
              hintText: "Placeholder",
              initialText: _position!.details!.advices.length >= 2 ? _position!.details!.advices.last : "",
              onSubmit: (value) async {
                _position!.details!.advices.add(value);
                Map<String, dynamic> data = {
                  "technicId1": 1,
                  "sectionId1": 1,
                  "advices1[]": _position!.details!.advices,
                };
                await sendData(data, progression);
              },
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        videoImport(
          planProvider,
          progression,
          videoData: _position!.details!.videos,
          onLongPress: (value) async {
            await progression.deleteVideoNote(
              value.videoUuid,
              _position!.uuid!,
            );
          },
          onSelectVideo: (videoList) async {
            _position!.details!.videos = videoList;
            Map<String, dynamic> data = {
              "technicId1": 1,
              "sectionId1": 1,
              "videos1[]": videoList.map((value) => value.videoUuid).toList(),
            };
            await sendData(data, progression);
          },
        ),
      ],
    );
  }

  Widget movement(
    PlanProvider planProvider,
    ProgressionProvider progression,
    TextTheme textTheme,
    AppLocalizations word,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 10,
        ),
        const Divider(
          color: ColorsPallete.blue80,
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                "${word.movement} :",
                style: textTheme.displayLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: RecorderWithDropdown(
                dropdownList: _movement!.details!.audios,
                onDelete: (value) async {
                  await progression.deleteAudioNote(value.uuid!);
                },
                onRecorded: (audio) async {
                  Map<String, dynamic> data = {
                    "technicId2": 1,
                    "sectionId2": 2,
                  };

                  data.addAll(
                    convertToFormData(
                      key: "audios2[]",
                      audioPath: audio.localPath!,
                    ),
                  );

                  await sendData(data, progression);
                },
              ),
            )
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Column(
          children: [
            AreaTextField(
              label: "Note n°1",
              hintText: "Placeholder",
              initialText: _movement!.details!.advices.isNotEmpty ? _position!.details!.advices.first : "",
              onSubmit: (value) async {
                _movement!.details!.advices.add(value);
                Map<String, dynamic> data = {
                  "technicId2": 1,
                  "sectionId2": 2,
                  "advices2[]": _movement!.details!.advices,
                };
                await sendData(data, progression);
              },
            ),
            const SizedBox(
              height: 16,
            ),
            AreaTextField(
              label: "Note n°2",
              hintText: "Placeholder",
              initialText: _movement!.details!.advices.length >= 2 ? _position!.details!.advices.last : "",
              onSubmit: (value) async {
                _movement!.details!.advices.add(value);
                Map<String, dynamic> data = {
                  "technicId2": 1,
                  "sectionId2": 2,
                  "advices2[]": _movement!.details!.advices,
                };
                await sendData(data, progression);
              },
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        videoImport(
          planProvider,
          progression,
          videoData: _movement!.details!.videos,
          onLongPress: (value) async {
            await progression.deleteVideoNote(
              value.videoUuid,
              _movement!.uuid!,
            );
          },
          onSelectVideo: (videoList) async {
            Map<String, dynamic> data = {
              "technicId2": 1,
              "sectionId2": 2,
              "videos2[]": videoList.map((value) => value.videoUuid).toList(),
            };
            await sendData(data, progression);
          },
        ),
      ],
    );
  }

  Widget exerciseAndDrill(
    PlanProvider planProvider,
    ProgressionProvider progression,
    TextTheme textTheme,
    AppLocalizations word,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 10,
        ),
        const Divider(
          color: ColorsPallete.blue80,
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                "${word.exerciseAndDrill} :",
                style: textTheme.displayLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: RecorderWithDropdown(
                dropdownList: _exercise!.details!.audios,
                onDelete: (value) async {
                  await progression.deleteAudioNote(value.uuid!);
                },
                onRecorded: (audioPath) async {
                  Map<String, dynamic> data = {
                    "technicId3": 1,
                    "sectionId3": 3,
                  };

                  data.addAll(
                    convertToFormData(
                      key: "audios3[]",
                      audioPath: audioPath.localPath!,
                    ),
                  );

                  await sendData(data, progression);
                },
              ),
            )
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Column(
          children: [
            AreaTextField(
              label: "Note n°1",
              hintText: "Placeholder",
              initialText: _exercise!.details!.advices.isNotEmpty ? _exercise!.details!.advices.first : "",
              onSubmit: (value) async {
                _exercise!.details!.advices.add(value);
                Map<String, dynamic> data = {
                  "technicId3": 1,
                  "sectionId3": 3,
                  "advices3[]": _exercise!.details!.advices,
                };
                await sendData(data, progression);
              },
            ),
            const SizedBox(
              height: 16,
            ),
            AreaTextField(
              label: "Note n°2",
              hintText: "Placeholder",
              initialText: _exercise!.details!.advices.length >= 2 ? _exercise!.details!.advices.last : "",
              onSubmit: (value) async {
                _exercise!.details!.advices.add(value);
                Map<String, dynamic> data = {
                  "technicId3": 1,
                  "sectionId3": 3,
                  "advices3[]": _exercise!.details!.advices,
                };
                await sendData(data, progression);
              },
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        videoImport(
          planProvider,
          progression,
          videoData: _exercise!.details!.videos,
          onLongPress: (value) async {
            await progression.deleteVideoNote(
              value.videoUuid,
              _exercise!.uuid!,
            );
          },
          onSelectVideo: (videoList) async {
            Map<String, dynamic> data = {
              "technicId3": 1,
              "sectionId3": 3,
              "videos3[]": videoList.map((value) => value.videoUuid).toList(),
            };
            await sendData(data, progression);
          },
        ),
      ],
    );
  }
}
