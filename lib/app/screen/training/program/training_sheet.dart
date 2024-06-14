import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class TrainingSheet extends StatefulWidget {
  const TrainingSheet({super.key});

  @override
  State<TrainingSheet> createState() => _TrainingSheetState();
}

class _TrainingSheetState extends State<TrainingSheet> {
  bool onError = false;
  String? path;
  final String defaultPdf =
      "https://spin360.madiapps.com/uploads/pdf/stepPlan/test-pdf-pdf-1718349220";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _getPath();
    });
  }

  _getPath() {
    var provider = Provider.of<ProgramProvider>(context, listen: false);
    setState(() async {
      path = await provider.trainingSheetPath(defaultPdf);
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
            showDialog(
              context: context,
              builder: (_) => MessageDialog(
                text: word.errorOnLoadingPrograms,
                dialogType: DialogType.error,
                primaryButtonText: word.yes,
                primaryButtonColor: ColorsPallete.green60,
                secondaryButtonText: word.no,
                primaryButtonAction: () {
                  programProvider.setErrorValue(hasError: false);
                  _getPath();
                },
              ),
            );
          }
        });
        return LoaderWrapper(
          isLoading: programProvider.isOnLoading,
          child: Container(
            padding:
                const EdgeInsets.only(top: 61, left: 16, right: 16, bottom: 31),
            width: MediaQuery.of(context).size.width - 32,
            height: MediaQuery.of(context).size.height - 60,
            child: Column(
              children: [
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
      ),
    );
  }
}
