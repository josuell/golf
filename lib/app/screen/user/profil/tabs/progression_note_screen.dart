import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/upload_video_button.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/recorder_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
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
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await getMenuImportList();
    });
  }

  Future<void> getMenuImportList() async {
    var provider = Provider.of<PlanProvider>(context, listen: false);
    await provider.getMenuImportList();
  }

  Widget videoImport(PlanProvider planProvider) {
    TextStyle textStyle = Theme.of(context).textTheme.displaySmall!.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        UploadVideoButton(
          height: 100,
          width: 100,
          iconSized: 20,
          textStyle: textStyle,
          menuImportData: planProvider.menuImportList,
          onCallback: (video) {},
        ),
        UploadVideoButton(
          height: 100,
          width: 100,
          iconSized: 20,
          textStyle: textStyle,
          menuImportData: planProvider.menuImportList,
          onCallback: (video) {},
        ),
        UploadVideoButton(
          height: 100,
          width: 100,
          iconSized: 20,
          textStyle: textStyle,
          menuImportData: planProvider.menuImportList,
          onCallback: (video) {},
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Consumer<PlanProvider>(builder: (context, planProvider, _) {
        return SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: CustomAppBar(title: word.myTrainingNote),
              ),
              planProvider.isLoading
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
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
                                          widget.sector.name[0].toUpperCase() +
                                              widget.sector.name
                                                  .substring(1)
                                                  .toLowerCase(),
                                          style: textTheme.titleSmall,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    const Divider(
                                      color: ColorsPallete.blue80,
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    position(planProvider, textTheme, word),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    const Divider(
                                      color: ColorsPallete.blue80,
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    movement(planProvider, textTheme, word),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    const Divider(
                                      color: ColorsPallete.blue80,
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    exerciseAndDrill(
                                        planProvider, textTheme, word),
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
        );
      }),
    );
  }

  Widget position(
      PlanProvider planProvider, TextTheme textTheme, AppLocalizations word) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                dropdownList: const ["Bonjour", "Salut"],
                onChange: (value) {},
                onRecorded: () {},
              ),
            )
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          "1  - conseil n°1 - Texte ( à prévoir en illimité)",
          style: textTheme.displaySmall!.copyWith(
            fontSize: 14,
          ),
        ),
        Text(
          "2  - conseil n°2 - Texte ( à prévoir en illimité)",
          style: textTheme.displaySmall!.copyWith(
            fontSize: 14,
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        videoImport(planProvider),
      ],
    );
  }

  Widget movement(
      PlanProvider planProvider, TextTheme textTheme, AppLocalizations word) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                dropdownList: const ["Bonjour", "Salut"],
                onChange: (value) {},
                onRecorded: () {},
              ),
            )
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          "1  - conseil n°1 - Texte ( à prévoir en illimité)",
          style: textTheme.displaySmall!.copyWith(
            fontSize: 14,
          ),
        ),
        Text(
          "2  - conseil n°2 - Texte ( à prévoir en illimité)",
          style: textTheme.displaySmall!.copyWith(
            fontSize: 14,
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        videoImport(planProvider),
      ],
    );
  }

  Widget exerciseAndDrill(
      PlanProvider planProvider, TextTheme textTheme, AppLocalizations word) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                dropdownList: const ["Bonjour", "Salut"],
                onChange: (value) {},
                onRecorded: () {},
              ),
            )
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          "1  - conseil n°1 - Texte ( à prévoir en illimité)",
          style: textTheme.displaySmall!.copyWith(
            fontSize: 14,
          ),
        ),
        Text(
          "2  - conseil n°2 - Texte ( à prévoir en illimité)",
          style: textTheme.displaySmall!.copyWith(
            fontSize: 14,
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        videoImport(planProvider),
      ],
    );
  }
}
