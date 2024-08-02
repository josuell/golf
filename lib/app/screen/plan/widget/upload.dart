import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/menu_import_list_model.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/choice_video_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/library_dialog.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

class Upload extends StatefulWidget {
  final List<MenuImportListModel> menuImportData;
  final void Function(FilePickerResult?)? onHandleUpload;
  final void Function(UnderSubThemeModel video) onCallback;
  final double? height;

  const Upload({
    super.key,
    this.onHandleUpload,
    required this.menuImportData,
    required this.onCallback,
    this.height = 160,
  });

  @override
  State<Upload> createState() => _UploadState();
}

class _UploadState extends State<Upload> {
  FilePickerResult result = const FilePickerResult([]);
  UnderSubThemeModel? video;

  uploadHandler() async {
    try {
      await _dialogBuilder(context);
    } catch (e) {
      throw Exception(e);
    } finally {
      if (widget.onHandleUpload != null) {
        widget.onHandleUpload!(result);
      }
    }
  }

  void openVideoLibraryDialog(BuildContext context, String uuid) {
    var provider = Provider.of<PlanProvider>(context, listen: false);
    showGeneralDialog(
      context: context,
      pageBuilder: (context, animation, secondaryAnimation) {
        return ChoiceVideoScreen(
          videoCategoriesUuid: uuid,
          getData: provider.getListVideoCategory,
          onCallback: (video) {
            widget.onCallback(video);
            setState(() {
              this.video = video;
            });
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  Future<void> _dialogBuilder(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (ctx) {
        return LibraryDialog(
          title: 'Importer une vidéo de',
          libraryList:
              widget.menuImportData.map((element) => element.title).toList(),
          onTap: (index, value) {
            openVideoLibraryDialog(context, widget.menuImportData[index].uuid);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: () => uploadHandler(),
      child: Container(
        width: double.maxFinite,
        height: 160,
        decoration: BoxDecoration(
          color: video != null ? null : ColorsPallete.blue80,
          image: video != null
              ? DecorationImage(
                  fit: BoxFit.cover,
                  image: CachedNetworkImageProvider(video!.videoThumbnail),
                )
              : null,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add,
                color: Colors.black,
              ),
            ),
            Text(
              "Importer une vidéo",
              style: textTheme.labelLarge?.copyWith(
                color: ColorsPallete.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
