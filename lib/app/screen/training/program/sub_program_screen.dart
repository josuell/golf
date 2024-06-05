import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/program_details_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class SubProgramScreen extends StatefulWidget {
  final ProgramModel program;
  const SubProgramScreen({super.key, required this.program});

  @override
  State<SubProgramScreen> createState() => _SubProgramScreenState();
}

class _SubProgramScreenState extends State<SubProgramScreen> {
  bool onError = false;
  List<SubProgramModel>? subProgramsFromSearch;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      fetchSubPrograms();
    });
  }

  _searchSubPrograms(String value) {
    setState(() {
      subProgramsFromSearch = widget.program.subPrograms
          .where(
            (element) =>
                element.name.toLowerCase().contains(value.toLowerCase()),
          )
          .toList();
    });
  }

  Future<void> fetchSubPrograms({bool fetchOnEmpty = false}) async {
    if (widget.program.subPrograms.isEmpty || fetchOnEmpty) {
      try {
        var provider = Provider.of<ProgramProvider>(context, listen: false);
        await provider.getSubPrograms(widget.program);
      } catch (error) {
        setState(() {
          onError = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<ProgramProvider>(builder: (context, provider, child) {
      SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
        if (onError) {
          showDialog(
              context: context,
              builder: (_) => MessageDialog(
                    text: word.errorOnLoadingPrograms,
                    dialogType: DialogType.error,
                    primaryButtonText: word.yes,
                    primaryButtonColor: ColorsPallete.green60,
                    secondaryButtonText: word.no,
                    autoCloseOnSencondButtonClicked: true,
                    primaryButtonAction: () {
                      fetchSubPrograms(fetchOnEmpty: true);
                    },
                  ));
        }
      });
      return LoaderWrapper(
        isLoading: provider.isOnLoading,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                CustomAppBar(
                  title: widget.program.name[0].toUpperCase() +
                      widget.program.name.substring(1).toLowerCase(),
                ),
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
                                  subProgramsFromSearch = null;
                                });
                              } else {
                                _searchSubPrograms(value);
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
                            )),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          word.programTextZone,
                          style: textTheme.titleSmall!.copyWith(fontSize: 16),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Expanded(
                          child: RefreshIndicator(
                            onRefresh: () async {
                              fetchSubPrograms(fetchOnEmpty: true);
                            },
                            color: Colors.white,
                            backgroundColor: ColorsPallete.green60,
                            displacement: 0,
                            edgeOffset: 10,
                            child: ListView.builder(
                                itemCount: subProgramsFromSearch?.length ??
                                    widget.program.subPrograms.length,
                                itemBuilder: ((context, index) {
                                  var subProgram =
                                      subProgramsFromSearch?[index] ??
                                          widget.program.subPrograms[index];
                                  return GestureDetector(
                                    onTap: () {
                                      pushWithNavBar(
                                          context,
                                          MaterialPageRoute(
                                              builder: (_) =>
                                                  ProgramDetailsScreen(
                                                    subProgram: subProgram,
                                                  )));
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      height: 162,
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(16),
                                        child: CustomCachedImage(
                                          imageUrl: subProgram.imageUrl,
                                        ),
                                      ),
                                    ),
                                  );
                                })),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
