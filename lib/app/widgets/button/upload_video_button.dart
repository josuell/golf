import 'dart:io';

import 'package:better_player/better_player.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/add/menu_import_list_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/import/choice_video_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/library_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_details_preview.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/video_utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:video_compress/video_compress.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class UploadVideoButton extends StatefulWidget {
  final List<MenuImportListModel>? menuImportData;
  final UnderSubThemeModel? video;
  final bool? openCamera;
  final void Function(FilePickerResult?)? onHandleUpload;
  final void Function(File video, File thumbnail)? onCapturing;
  final void Function(UnderSubThemeModel? video)? onSelectVideo;
  final void Function(UnderSubThemeModel? video)? onDelete;
  final void Function(UnderSubThemeModel? video)? onLongPress;
  final void Function()? onTap;
  final double? height;
  final double? width;
  final TextStyle? textStyle;
  final double? iconSized;
  final bool? enableThumbnailClicked;
  final bool? modeSelection;
  final bool? isVideoUploaded;
  final void Function(bool selectionMode)? onSelectionMode;

  const UploadVideoButton({
    super.key,
    this.onHandleUpload,
    this.menuImportData,
    this.onSelectVideo,
    this.onDelete,
    this.height = 160,
    this.width = double.maxFinite,
    this.onTap,
    this.video,
    this.textStyle,
    this.iconSized,
    this.enableThumbnailClicked = false,
    this.modeSelection = false,
    this.onLongPress,
    this.openCamera = false,
    this.onCapturing,
    this.isVideoUploaded = false,
    this.onSelectionMode,
  });

  @override
  State<UploadVideoButton> createState() => _UploadVideoButtonState();
}

class _UploadVideoButtonState extends State<UploadVideoButton> {
  UnderSubThemeModel? video;
  bool modeSelection = false;
  double compressingProgress = 0;
  bool isCompressing = false;
  bool isUploading = false;

  @override
  void initState() {
    super.initState();
    if (widget.video != null) {
      video = widget.video;
    }
    modeSelection = widget.modeSelection!;
  }

  Future<File> generatedThumbnail(String filePath) async {
    String? thumbnailFile = await VideoThumbnail.thumbnailFile(
      video: filePath,
      thumbnailPath: (await getTemporaryDirectory()).path,
      imageFormat: ImageFormat.JPEG,
    );
    File file = File(thumbnailFile!);
    return file;
  }

  Future<void> openCamera() async {
    XFile? videoCaptured = await ImagePicker().pickVideo(
      source: ImageSource.camera,
      maxDuration: const Duration(seconds: 60),
    );
    if (videoCaptured != null) {
      var temp = await getTemporaryDirectory();
      setState(() {
        isCompressing = true;
      });
      compressVideo(videoCaptured.path).then((sourceFile) async {
        File destinationFile = File("${temp.path}/${videoCaptured.name}");
        await sourceFile.copy(destinationFile.path);
        File thumbnail = await generatedThumbnail(destinationFile.path);
        setState(() {
          isUploading = true;
          video = null;
        });
        if (widget.onCapturing != null) {
          widget.onCapturing!(destinationFile, thumbnail);
        }
      });
    }
  }

  Future<File> compressVideo(String path) async {
    try {
      MediaInfo? mediaInfo = await VideoCompress.compressVideo(
        path,
        quality: VideoQuality.MediumQuality,
        deleteOrigin: true,
      );
      return mediaInfo!.file!;
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;

    return Consumer<PlanProvider>(builder: (context, planProvider, _) {
      return InkWell(
        onTap: () async {
          if (widget.openCamera! && video == null) {
            await openCamera();
          } else {
            if (!widget.enableThumbnailClicked! || (widget.enableThumbnailClicked! && video == null)) {
              _dialogBuilder(widget.menuImportData!, word);
            }
          }
        },
        onLongPress: () {
          if (widget.onLongPress != null) {
            widget.onLongPress!(video);
          }
          if (video != null) {
            setState(() {
              modeSelection = true;
            });
            if (widget.onSelectionMode != null) {
              widget.onSelectionMode!(modeSelection);
            }
          }
        },
        child: Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
          ),
          child: Stack(
            children: [
              (widget.enableThumbnailClicked! && video != null)
                  ? Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: VideoDetailsPreview(
                          defaultImageUrl: video!.videoThumbnail!,
                          onThumbnailClicked: () async {
                            String filename = video!.videoUrl!.split("/").last;
                            var temp = await getTemporaryDirectory();
                            File file = File("${temp.path}/$filename");
                            if (file.existsSync()) {
                              VideoUtils.displayVideo(
                                context: context,
                                videoUrl: file.path,
                                defaultImageUrl: video!.videoThumbnail!,
                                isLocalVideo: true,
                                format: null,
                              );
                            } else {
                              VideoUtils.displayVideo(
                                context: context,
                                videoUrl: video!.videoUrl!,
                                defaultImageUrl: video!.videoThumbnail!,
                                format: !widget.isVideoUploaded! ? BetterPlayerVideoFormat.hls : null,
                              );
                            }
                          },
                        ),
                      ),
                    )
                  : Positioned.fill(
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: video != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: CustomCachedImage(
                                      imageUrl: video!.videoThumbnail!,
                                    ),
                                  )
                                : Container(
                                    decoration: BoxDecoration(
                                      color: ColorsPallete.blue80,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                          ),
                          Visibility(
                            visible: video == null && !isCompressing,
                            child: Positioned.fill(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: const BoxDecoration(
                                      color: Colors.green,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.add,
                                      color: Colors.black,
                                      size: widget.iconSized,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 5),
                                    child: Text(
                                      word.importVideo,
                                      textAlign: TextAlign.center,
                                      style: widget.textStyle ??
                                          textTheme.labelLarge?.copyWith(
                                            color: ColorsPallete.white,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
              Visibility(
                visible: modeSelection && widget.enableThumbnailClicked!,
                child: Positioned.fill(
                  child: Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              Visibility(
                visible: modeSelection && widget.enableThumbnailClicked!,
                child: Positioned(
                  top: 5,
                  right: 5,
                  child: SizedBox(
                    height: 30,
                    width: 30,
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          modeSelection = false;
                        });
                        if (widget.onSelectionMode != null) {
                          widget.onSelectionMode!(modeSelection);
                        }
                      },
                      style: IconButton.styleFrom(
                        backgroundColor: ColorsPallete.blue80,
                      ),
                      padding: EdgeInsets.zero,
                      icon: const Icon(
                        FontAwesomeIcons.xmark,
                        color: Colors.white,
                        size: 15,
                      ),
                    ),
                  ),
                ),
              ),
              Visibility(
                visible: modeSelection && widget.enableThumbnailClicked!,
                child: Positioned(
                  top: 5,
                  left: 5,
                  child: SizedBox(
                    height: 30,
                    width: 30,
                    child: IconButton(
                      onPressed: () {
                        if (widget.onDelete != null) {
                          widget.onDelete!(video);
                          setState(() {
                            video = null;
                          });
                        }
                        setState(() {
                          modeSelection = false;
                        });
                        if (widget.onSelectionMode != null) {
                          widget.onSelectionMode!(modeSelection);
                        }
                      },
                      style: IconButton.styleFrom(
                        backgroundColor: ColorsPallete.red40,
                      ),
                      padding: EdgeInsets.zero,
                      icon: const Icon(
                        FontAwesomeIcons.trash,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ),
                ),
              ),
              Visibility(
                visible: isCompressing && video == null,
                child: Positioned.fill(
                  child: Center(
                    child: Text(
                      isUploading ? "Uploading..." : "Compressing...",
                      style: textTheme.displayMedium!.copyWith(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  void _openVideoLibraryDialog(String uuid) async {
    showGeneralDialog(
      context: context,
      useRootNavigator: false,
      pageBuilder: (BuildContext ctx, animation, secondaryAnimation) {
        return ChoiceVideoScreen(
          videoCategoriesUuid: uuid,
          onCallback: (video) {
            setState(() {
              this.video = video;
            });
            widget.onSelectVideo!(video);
            Navigator.of(ctx).pop();
          },
        );
      },
    );
  }

  Future<void> _dialogBuilder(List<MenuImportListModel> menuImportData, AppLocalizations word) async {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return LibraryDialog(
          title: word.importVideo,
          libraryList: menuImportData.map((element) => element.title).toList(),
          onTap: (index, value) async {
            Navigator.of(ctx).pop();
            _openVideoLibraryDialog(menuImportData[index].uuid);
          },
        );
      },
    );
  }
}
