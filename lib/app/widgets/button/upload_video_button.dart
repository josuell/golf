import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/add/menu_import_list_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/import/choice_video_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/library_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_details_preview.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/video_utils.dart';
import 'package:provider/provider.dart';

class UploadVideoButton extends StatefulWidget {
  final List<MenuImportListModel> menuImportData;
  final UnderSubThemeModel? video;
  final void Function(FilePickerResult?)? onHandleUpload;
  final void Function(UnderSubThemeModel? video) onSelectVideo;
  final void Function(UnderSubThemeModel? video)? onLongPress;
  final void Function()? onTap;
  final double? height;
  final double? width;
  final TextStyle? textStyle;
  final double? iconSized;
  final bool? enableThumbnailClicked;

  const UploadVideoButton({
    super.key,
    this.onHandleUpload,
    required this.menuImportData,
    required this.onSelectVideo,
    this.onLongPress,
    this.height = 160,
    this.width = double.maxFinite,
    this.onTap,
    this.video,
    this.textStyle,
    this.iconSized,
    this.enableThumbnailClicked = false,
  });

  @override
  State<UploadVideoButton> createState() => _UploadVideoButtonState();
}

class _UploadVideoButtonState extends State<UploadVideoButton> {
  UnderSubThemeModel? video;

  @override
  void initState() {
    super.initState();
    if (widget.video != null) {
      video = widget.video;
    }
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;

    return Consumer<PlanProvider>(builder: (context, planProvider, _) {
      return InkWell(
        onTap: () {
          if (!widget.enableThumbnailClicked! ||
              (widget.enableThumbnailClicked! && video == null)) {
            _dialogBuilder(widget.menuImportData, word);
          }
        },
        onLongPress: () {
          if (widget.onLongPress != null) {
            widget.onLongPress!(video!);
            setState(() {
              video = null;
            });
          }
        },
        child: (widget.enableThumbnailClicked! && video != null)
            ? SizedBox(
                width: widget.width,
                height: widget.height,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: VideoDetailsPreview(
                    defaultImageUrl: video!.videoThumbnail,
                    onThumbnailClicked: () {
                      VideoUtils.displayVideo(
                        context: context,
                        videoUrl: video!.videoUrl,
                        defaultImageUrl: video!.videoThumbnail,
                      );
                    },
                  ),
                ),
              )
            : SizedBox(
                width: widget.width,
                height: widget.height,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: video != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: CachedNetworkImage(
                                imageUrl: video!.videoThumbnail,
                              ),
                            )
                          : Container(
                              decoration: BoxDecoration(
                                color: ColorsPallete.blue80,
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                    ),
                    Positioned.fill(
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
            widget.onSelectVideo(video);
            Navigator.of(ctx).pop();
          },
        );
      },
    );
  }

  Future<void> _dialogBuilder(
      List<MenuImportListModel> menuImportData, AppLocalizations word) async {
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
