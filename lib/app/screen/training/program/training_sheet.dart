import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:provider/provider.dart';

class TrainingSheet extends StatefulWidget {
  final int stepPlanId;
  const TrainingSheet({super.key, required this.stepPlanId});

  @override
  State<TrainingSheet> createState() => _TrainingSheetState();
}

class _TrainingSheetState extends State<TrainingSheet> {
  bool onError = false;
  String? path;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _getPath();
    });
  }

  Future<void> _getPath() async {
    var provider = Provider.of<ProgramProvider>(context, listen: false);
    String? path =
        await provider.trainingSheetPath(stepPlanId: widget.stepPlanId);
    setState(() {
      this.path = path;
    });
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<ProgramProvider>(
      builder: (context, programProvider, child) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          if (programProvider.hasError || onError) {
            setState(() {
              onError = false;
            });
            programProvider.setErrorValue(hasError: false);
            DialogUtils.showMessageDialog(
              context,
              text: word.errorOnLoadingPrograms,
              dialogType: DialogType.error,
              primaryButtonText: word.yes,
              primaryButtonColor: ColorsPallete.green60,
              secondaryButtonText: word.no,
              primaryButtonAction: (ctx) {
                programProvider.setErrorValue(hasError: false);
                _getPath();
              },
            );
          }
        });
        return LoaderWrapper(
          isLoading: programProvider.isLoading,
          child: Container(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 33),
            width: MediaQuery.of(context).size.width - 32,
            height: MediaQuery.of(context).size.height - 60,
            child: Column(
              children: [
                Row(
                  children: [
                    const Spacer(),
                    SizedBox(
                      width: 25,
                      child: IconButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: const Icon(
                          FontAwesomeIcons.xmark,
                          color: ColorsPallete.blue80,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  word.trainingSheet,
                  style: textTheme.titleSmall!.copyWith(
                    fontSize: 16,
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                pdfViewer(path)
              ],
            ),
          ),
        );
      },
    );
  }

  Widget pdfViewer(String? path) {
    if (path == null) {
      return Expanded(
        child: Container(
          color: const Color(0xFFD9D9D9),
        ),
      );
    }
    return Expanded(
      child: PDFView(
        filePath: path,
        enableSwipe: true,
        autoSpacing: false,
        pageFling: false,
        fitEachPage: true,
      ),
    );
  }
}
