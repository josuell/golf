import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/add/menu_import_list_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/import/choice_video_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/library_dialog.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class UploadVideoButton extends StatefulWidget {
  final List<MenuImportListModel> menuImportData;
  final UnderSubThemeModel? video;
  final void Function(FilePickerResult?)? onHandleUpload;
  final void Function(UnderSubThemeModel video) onCallback;
  final void Function()? onTap;
  final double? height;
  final double? width;
  final TextStyle? textStyle;
  final double? iconSized;

  const UploadVideoButton({
    super.key,
    this.onHandleUpload,
    required this.menuImportData,
    required this.onCallback,
    this.height = 160,
    this.width = double.maxFinite,
    this.onTap,
    this.video,
    this.textStyle,
    this.iconSized,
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
          _dialogBuilder(widget.menuImportData, word);
        },
        child: Container(
          width: widget.width,
          height: widget.height,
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
                child: Icon(
                  Icons.add,
                  color: Colors.black,
                  size: widget.iconSized,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Text(
                word.importVideo,
                textAlign: TextAlign.center,
                style: widget.textStyle ??
                    textTheme.labelLarge?.copyWith(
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
