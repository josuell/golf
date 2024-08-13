import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/add/menu_import_list_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/choice_video_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/library_dialog.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

class Upload extends StatefulWidget {
  final List<MenuImportListModel> menuImportData;
  final UnderSubThemeModel? video;
  final void Function(FilePickerResult?)? onHandleUpload;
  final void Function(UnderSubThemeModel video) onCallback;
  final void Function()? onTap;
  final double? height;

  const Upload({
    super.key,
    this.onHandleUpload,
    required this.menuImportData,
    required this.onCallback,
    this.height = 160,
    this.onTap,
    this.video,
  });

  @override
  State<Upload> createState() => _UploadState();
}

class _UploadState extends State<Upload> {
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

    return Consumer<PlanProvider>(builder: (context, planProvider, _) {
      return InkWell(
        onTap: () {
          _dialogBuilder(widget.menuImportData);
        },
        child: Container(
          width: double.maxFinite,
          height: 160,
          decoration: BoxDecoration(
            color: video != null ? null : ColorsPallete.blue80,
            image: video != null
                ? DecorationImage(
                    fit: BoxFit.cover,
                    image: CachedNetworkImageProvider(
                      video!.videoThumbnail,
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
            widget.onCallback(video);
            Navigator.of(ctx).pop();
          },
        );
      },
    );
  }

  Future<void> _dialogBuilder(List<MenuImportListModel> menuImportData) async {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return LibraryDialog(
          title: 'Importer une vidéo de',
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
