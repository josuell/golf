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
      await _dialogBuilder();
    } catch (e) {
      throw Exception(e);
    } finally {
      if (widget.onHandleUpload != null) {
        widget.onHandleUpload!(result);
      }
    }
  }

  void openVideoLibraryDialog(String uuid) {
    showGeneralDialog(
      context: context,
      pageBuilder: (context, animation, secondaryAnimation) {
        return ChoiceVideoScreen(
          videoCategoriesUuid: uuid,
          onCallback: (video) {},
        );
      },
    );
  }

  Future<void> _dialogBuilder() {
    return showDialog<void>(
      context: context,
      builder: (context) {
        return LibraryDialog(
          title: 'Importer une vidéo de',
          libraryList:
              widget.menuImportData.map((element) => element.title).toList(),
          onTap: (index, value) {
            openVideoLibraryDialog(widget.menuImportData[index].uuid);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Consumer<PlanProvider>(builder: (context, planProvider, _) {
      return InkWell(
        onTap: () => uploadHandler(),
        child: Container(
          width: double.maxFinite,
          height: 160,
          decoration: BoxDecoration(
            color: planProvider.videoUnderSubThemeModel != null
                ? null
                : ColorsPallete.blue80,
            image: planProvider.videoUnderSubThemeModel != null
                ? DecorationImage(
                    fit: BoxFit.cover,
                    image: CachedNetworkImageProvider(
                      planProvider.videoUnderSubThemeModel!.videoThumbnail,
                    ),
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
    });
  }
}
