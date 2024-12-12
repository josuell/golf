import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/speed_training_provider.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_model.dart';
import 'package:inside_golf_mobile/app/screen/training/speed_training/issue_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../../../features/testing/provider/testing_home_provider.dart';
import '../../../features/testing/provider/testing_provider.dart';

class SubThemeScreen extends StatefulWidget {
  final SpeedTrainingModel speedTraining;
  final bool? isFromTest;

  const SubThemeScreen({
    super.key,
    this.isFromTest,
    required this.speedTraining,
  });

  @override
  State<SubThemeScreen> createState() => _SubThemeScreenState();
}

class _SubThemeScreenState extends State<SubThemeScreen> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      fetchSubThemes();
    });
  }

  fetchSubThemes({bool refetch = false}) async {
    if (widget.speedTraining.subThemes == null || refetch) {
      await Provider.of<SpeedTrainingProvider>(context, listen: false).getSubThemes(
        speedTraining: widget.speedTraining,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<SpeedTrainingProvider>(builder: (context, provider, child) {
      SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
        if (provider.hasError) {
          provider.resetError();
          DialogUtils.showMessageDialog(
            context,
            text: word.errorOnLoadingPrograms,
            dialogType: DialogType.error,
            primaryButtonText: word.yes,
            primaryButtonColor: ColorsPallete.green60,
            secondaryButtonText: word.no,
            autoCloseOnPrimaryButtonClicked: true,
            autoCloseOnSencondButtonClicked: true,
            primaryButtonAction: (ctx) {
              fetchSubThemes(refetch: true);
            },
          );
        }
      });
      return LoaderWrapper(
        isLoading: provider.isLoading,
        child: Scaffold(
            appBar: AppBar(
              toolbarHeight: 0,
            ),
            body: SafeArea(
              child: Column(
                children: [
                  CustomAppBar(
                    title: widget.speedTraining.title,
                    onPressed: () async {
                      if (widget.isFromTest != null && widget.isFromTest!) {
                        TestingHomeProvider provider = Provider.of<TestingHomeProvider>(context, listen: false);
                        TestingProvider testprovider = Provider.of<TestingProvider>(context, listen: false);
                        await provider.getTestingHomeData(context).then((value) {
                          testprovider.resetTestOptions();
                          if (!context.mounted) {
                            return;
                          }
                          Navigator.of(context).popUntil(ModalRoute.withName("startTest"));
                        });
                      }
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 100),
                    child: SingleChildScrollView(
                      child: RefreshIndicator(
                        onRefresh: () async {
                          fetchSubThemes(refetch: true);
                        },
                        color: Colors.white,
                        backgroundColor: ColorsPallete.green60,
                        displacement: 0,
                        edgeOffset: 10,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Builder(builder: (context) {
                            final width = MediaQuery.of(context).size.width;
                            const height = 214;
                            const double spacing = 16;
                            final aspecRatio = ((width - spacing) / 2) / height;
                            if (!provider.isLoading && (widget.speedTraining.subThemes == null || widget.speedTraining.subThemes!.isEmpty)) {
                              return const NoDataBloc();
                            }
                            return GridView.builder(
                                itemCount: widget.speedTraining.subThemes?.length ?? 0,
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2, crossAxisSpacing: spacing, mainAxisSpacing: spacing, childAspectRatio: aspecRatio),
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  var subTheme = widget.speedTraining.subThemes![index];
                                  return GestureDetector(
                                    onTap: () {
                                      pushScreenWithNavBar(
                                          context,
                                          IssueScreen(
                                            subThemeModel: widget.speedTraining.subThemes![index],
                                          ));
                                    },
                                    child: SizedBox(
                                      height: 214,
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(8),
                                            child: CustomCachedImage(
                                              imageUrl: subTheme.imageUrl,
                                              onErrorWidget: Image.asset(
                                                AppImageAssets.photo2,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          Positioned.fill(
                                            child: Center(
                                              child: Text(
                                                subTheme.title,
                                                style: textTheme.titleSmall!.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                });
                          }),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )),
      );
    });
  }
}
