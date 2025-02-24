import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/speed_training_provider.dart';
import 'package:inside_golf_mobile/app/screen/training/speed_training/sub_theme_screen.dart';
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

class SpeedTrainingsScreen extends StatefulWidget {
  const SpeedTrainingsScreen({super.key});

  @override
  State<SpeedTrainingsScreen> createState() => _SpeedTrainingsScreenState();
}

class _SpeedTrainingsScreenState extends State<SpeedTrainingsScreen> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      fetchSpeedTrainings(refetch: true);
    });
  }

  Future<void> fetchSpeedTrainings({bool refetch = false}) async {
    if (refetch) {
      await Provider.of<SpeedTrainingProvider>(context, listen: false).getSpeedTrainings();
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
              fetchSpeedTrainings(refetch: true);
            },
          );
        }
      });
      return LoaderWrapper(
        isLoading: provider.isLoading,
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: const TextScaler.linear(.95),
          ),
          child: Scaffold(
              appBar: AppBar(
                toolbarHeight: 0,
              ),
              body: SafeArea(
                child: Column(
                  children: [
                    CustomAppBar(title: word.speedTraining),
                    const SizedBox(
                      height: 16,
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: RefreshIndicator(
                                onRefresh: () async {
                                  fetchSpeedTrainings(refetch: true);
                                },
                                color: Colors.white,
                                backgroundColor: ColorsPallete.green60,
                                displacement: 0,
                                edgeOffset: 10,
                                child: Builder(builder: (context) {
                                  final width = MediaQuery.of(context).size.width;
                                  const height = 214;
                                  const double spacing = 16;
                                  final aspecRatio = ((width - spacing) / 2) / height;
                                  if (!provider.isLoading && provider.speedTrainings.isEmpty) {
                                    return const NoDataBloc();
                                  }
                                  return GridView.builder(
                                      itemCount: provider.speedTrainings.length,
                                      physics: const NeverScrollableScrollPhysics(),
                                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: spacing,
                                        mainAxisSpacing: spacing,
                                        childAspectRatio: aspecRatio,
                                      ),
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        var speedTraining = provider.speedTrainings[index];
                                        return GestureDetector(
                                          onTap: () {
                                            pushScreenWithNavBar(
                                              context,
                                              SubThemeScreen(
                                                speedTraining: provider.speedTrainings[index],
                                              ),
                                            );
                                          },
                                          child: SizedBox(
                                            height: 214,
                                            child: Stack(
                                              fit: StackFit.expand,
                                              children: [
                                                ClipRRect(
                                                  borderRadius: BorderRadius.circular(8),
                                                  child: CustomCachedImage(
                                                    imageUrl: speedTraining.imageUrl,
                                                    onErrorWidget: Image.asset(
                                                      AppImageAssets.photo2,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                                Positioned.fill(
                                                  child: Center(
                                                    child: Text(
                                                      speedTraining.title,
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
                            const SizedBox(
                              height: 50,
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ),
      );
    });
  }
}
