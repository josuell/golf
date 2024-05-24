import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/screen/training/program/sub_program_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/insert_widget.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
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
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      fetchPrograms();
    });
  }

  bool onError = false;
  fetchPrograms({bool refetchOnNull = false}) async {
    onError = false;
    try {
      var provider = Provider.of<ProgramProvider>(context, listen: false);
      if (provider.programs.isEmpty || refetchOnNull == true) {
        await Provider.of<ProgramProvider>(context, listen: false)
            .getAllPrograms();
      }
    } catch (error) {
      setState(() {
        onError = true;
      });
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
                    autoCloseOnPrimaryButtonClicked: true,
                    autoCloseOnSencondButtonClicked: true,
                    primaryButtonAction: () {
                      fetchPrograms();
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
                            onChange: (value) {},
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
                          word.programsInfo,
                          style: textTheme.titleSmall!.copyWith(fontSize: 16),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Expanded(
                            child: RefreshIndicator(
                                onRefresh: () async {
                                  fetchPrograms(refetchOnNull: true);
                                },
                                color: Colors.white,
                                backgroundColor: ColorsPallete.green60,
                                displacement: 0,
                                edgeOffset: 10,
                                child: GridView.builder(
                                    itemCount: provider.programs.length,
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 2,
                                            mainAxisSpacing: 5,
                                            crossAxisSpacing: 5,
                                            childAspectRatio: 0.75),
                                    itemBuilder: (context, index) {
                                      var program = provider.programs[index];
                                      return Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            child: CustomCachedImage(
                                              imageUrl: program.imageUrl,
                                            ),
                                          ),
                                          Positioned.fill(
                                            child: Padding(
                                              padding: const EdgeInsets.all(8),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: CustomTextButton(
                                                            text: program.name,
                                                            textStyle: textTheme
                                                                .displaySmall!,
                                                            onPressed: () {
                                                              pushScreenWithNavBar(
                                                                  context,
                                                                  ProgramScreen(
                                                                    program:
                                                                        program,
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
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        20)),
                                                        child: IconButton(
                                                          onPressed: () {},
                                                          icon: Image.asset(
                                                            AppIconAssets
                                                                .eyeIcon,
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
                                    })))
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
