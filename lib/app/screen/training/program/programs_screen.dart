import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/screen/training/program/sub_program_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/encart/encart_middle.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class ProgramsScreen extends StatefulWidget {
  const ProgramsScreen({super.key});

  @override
  State<ProgramsScreen> createState() => _ProgramsScreenState();
}

class _ProgramsScreenState extends State<ProgramsScreen> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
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
          DialogUtils.showMessageDialog(
            context,
            text: word.errorOnLoadingPrograms,
            dialogType: DialogType.error,
            primaryButtonText: word.yes,
            primaryButtonColor: ColorsPallete.green60,
            secondaryButtonText: word.no,
            primaryButtonAction: (ctx) {
              programProvider.setErrorValue(hasError: false);
              programProvider.getAllPrograms();
            },
          );
        }
      });
      return LoaderWrapper(
          isLoading: programProvider.isLoading,
          child: Scaffold(
              appBar: AppBar(
                toolbarHeight: 0,
              ),
              body: SafeArea(
                child: Column(
                  children: [
                    CustomAppBar(title: word.programs),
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
                                    .searchPrograms(searchController.text);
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
                              style:
                                  textTheme.titleSmall!.copyWith(fontSize: 16),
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
                                  final width =
                                      MediaQuery.of(context).size.width;
                                  const height = 214;
                                  const double spacing = 16;
                                  final aspectRatio =
                                      ((width - spacing) / 2) / height;

                                  if (programProvider
                                          .programsFromSearch.isEmpty &&
                                      !programProvider.isLoading) {
                                    return const NoDataBloc();
                                  }

                                  return GridView.builder(
                                    itemCount: programProvider
                                        .programsFromSearch.length,
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      mainAxisSpacing: spacing,
                                      crossAxisSpacing: spacing,
                                      childAspectRatio: aspectRatio,
                                    ),
                                    itemBuilder: (context, index) {
                                      var program = programProvider
                                              .programsFromSearch.isNotEmpty
                                          ? programProvider
                                              .programsFromSearch[index]
                                          : programProvider.programs[index];
                                      return EncartMiddle(
                                        name: program.name,
                                        infoList: program.specifications,
                                        imageUrl: program.imageUrl,
                                        onPressed: () {
                                          pushScreenWithNavBar(
                                            context,
                                            SubProgramScreen(
                                              program: program,
                                            ),
                                          );
                                        },
                                      );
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
