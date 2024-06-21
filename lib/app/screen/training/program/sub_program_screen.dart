import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/program_details_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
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
  const SubProgramScreen({
    super.key,
    required this.program,
  });

  @override
  State<SubProgramScreen> createState() => _SubProgramScreenState();
}

class _SubProgramScreenState extends State<SubProgramScreen> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      fetchSubPrograms();
    });
  }

  Future<void> fetchSubPrograms() async {
    var provider = Provider.of<ProgramProvider>(context, listen: false);
    await provider.getSubPrograms(widget.program);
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
              autoCloseOnSencondButtonClicked: true,
              primaryButtonAction: () {
                fetchSubPrograms();
              },
            ),
          );
        }
      });
      return LoaderWrapper(
        isLoading: programProvider.isLoading,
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
                          controller: searchController,
                          hintText: word.programsHint,
                          onChange: (value) {
                            programProvider
                                .searchSubPrograms(searchController.text);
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
                          word.programTextZone,
                          style: textTheme.titleSmall!.copyWith(fontSize: 16),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Expanded(
                          child: RefreshIndicator(
                            onRefresh: () async {
                              programProvider.getSubPrograms(widget.program);
                            },
                            color: Colors.white,
                            backgroundColor: ColorsPallete.green60,
                            displacement: 0,
                            edgeOffset: 10,
                            child: Builder(builder: (context) {
                              if (!programProvider.isLoading &&
                                  programProvider.subPrograms.isEmpty) {
                                return const NoDataBloc();
                              }
                              return ListView.builder(
                                  itemCount: programProvider
                                          .subProgramsFromSearch.isNotEmpty
                                      ? programProvider
                                          .subProgramsFromSearch.length
                                      : programProvider.subPrograms.length,
                                  itemBuilder: ((context, index) {
                                    var subProgram = programProvider
                                            .subProgramsFromSearch.isNotEmpty
                                        ? programProvider
                                            .subProgramsFromSearch[index]
                                        : programProvider.subPrograms[index];
                                    return GestureDetector(
                                      onTap: () {
                                        pushWithNavBar(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                ProgramDetailsScreen(
                                              subProgramTitle: subProgram.name,
                                              subProgramID: subProgram.id,
                                            ),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 8),
                                        height: 162,
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          child: CustomCachedImage(
                                            imageUrl: subProgram.imageUrl,
                                          ),
                                        ),
                                      ),
                                    );
                                  }));
                            }),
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
