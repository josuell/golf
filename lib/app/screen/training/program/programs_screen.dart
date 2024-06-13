import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/sub_program_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class ProgramsScreen extends StatefulWidget {
  const ProgramsScreen({super.key});

  @override
  State<ProgramsScreen> createState() => _ProgramsScreenState();
}

class _ProgramsScreenState extends State<ProgramsScreen> {
  List<ProgramModel>? programsFromSearch;
  @override
  void initState() {
    super.initState();
  }

  _searchPrograms(String value) {
    var provider = Provider.of<ProgramProvider>(context, listen: false);
    setState(() {
      programsFromSearch = provider.programs
          .where(
            (element) =>
                element.name.toLowerCase().contains(value.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<ProgramProvider>(
        builder: (context, programProvider, child) {
      SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
        if (programProvider.hasError) {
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
                programProvider.getAllPrograms();
              },
            ),
          );
        }
      });
      return LoaderWrapper(
          isLoading: programProvider.isOnLoading,
          child: Scaffold(
              body: SafeArea(
            child: Column(
              children: [
                CustomAppBar(title: word.programs),
                const SizedBox(
                  height: 16,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        CustomTextField(
                          hintText: word.programsHint,
                          onChange: (value) {
                            if (value.isEmpty) {
                              setState(() {
                                programsFromSearch = null;
                              });
                            } else {
                              _searchPrograms(value);
                            }
                          },
                          validator: (validator) => null,
                          prefixIcon: Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 5),
                            padding: const EdgeInsets.all(5),
                            height: 38,
                            width: 38,
                            child: SvgPicture.asset(
                              AppIconAssets.searchIcon,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          word.programsInfo,
                          style: textTheme.titleSmall!.copyWith(fontSize: 16),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Expanded(
                          child: RefreshIndicator(
                            onRefresh: programProvider.getAllPrograms,
                            color: Colors.white,
                            backgroundColor: ColorsPallete.green60,
                            displacement: 0,
                            edgeOffset: 10,
                            child: Builder(builder: (context) {
                              final width = MediaQuery.of(context).size.width;
                              const height = 214;
                              const double spacing = 16;
                              final aspectRatio =
                                  ((width - spacing) / 2) / height;
                              return GridView.builder(
                                itemCount: programsFromSearch?.length ??
                                    programProvider.programs.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: spacing,
                                  crossAxisSpacing: spacing,
                                  childAspectRatio: aspectRatio,
                                ),
                                itemBuilder: (context, index) {
                                  var program = programsFromSearch?[index] ??
                                      programProvider.programs[index];
                                  return ProgramWidget(programModel: program);
                                },
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )));
    });
  }
}

class ProgramWidget extends StatefulWidget {
  final ProgramModel programModel;
  const ProgramWidget({
    super.key,
    required this.programModel,
  });

  @override
  State<ProgramWidget> createState() => _ProgramWidgetState();
}

class _ProgramWidgetState extends State<ProgramWidget> {
  bool showInfo = false;
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Stack(
      fit: StackFit.expand,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: CustomCachedImage(
            imageUrl: widget.programModel.imageUrl,
          ),
        ),
        Positioned.fill(
            child: AnimatedOpacity(
          opacity: showInfo ? 1 : 0,
          duration: const Duration(milliseconds: 200),
          child: Container(
            decoration: BoxDecoration(
                color: ColorsPallete.blue80.withOpacity(.6),
                borderRadius: BorderRadius.circular(16)),
          ),
        )),
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Visibility(
                    visible: showInfo,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(
                          widget.programModel.specifications.length,
                          (index) => Text(
                            widget.programModel.specifications[index],
                            textAlign: TextAlign.start,
                            style: textTheme.displayMedium!.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextButton(
                          text: widget.programModel.name,
                          textStyle:
                              textTheme.displaySmall!.copyWith(fontSize: 11),
                          onPressed: () {
                            pushScreenWithNavBar(
                                context,
                                SubProgramScreen(
                                  program: widget.programModel,
                                ));
                          }),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20)),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            showInfo = !showInfo;
                          });
                        },
                        icon: Image.asset(
                          showInfo
                              ? AppIconAssets.eyeSlashIcon
                              : AppIconAssets.eyeIcon,
                          width: 15,
                          height: 15,
                          fit: BoxFit.cover,
                        ),
                        color: Colors.white,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
