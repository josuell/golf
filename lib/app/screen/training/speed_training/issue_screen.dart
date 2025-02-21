import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/speed_training_provider.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_sub_theme_model.dart';
import 'package:inside_golf_mobile/app/screen/training/speed_training/issue_details_dart.dart';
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

class IssueScreen extends StatefulWidget {
  final SpeedTrainingSubThemeModel subThemeModel;
  const IssueScreen({
    super.key,
    required this.subThemeModel,
  });

  @override
  State<IssueScreen> createState() => _IssueScreenState();
}

class _IssueScreenState extends State<IssueScreen> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      fetchIssues();
    });
  }

  Future<void> fetchIssues({bool refetch = false}) async {
    await Provider.of<SpeedTrainingProvider>(context, listen: false).getIssues(subTheme: widget.subThemeModel);
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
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
              fetchIssues(refetch: true);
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
                    CustomAppBar(title: word.whatIsYourProblem),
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
                                  fetchIssues(refetch: true);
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
                                  if (!provider.isLoading && (widget.subThemeModel.issues == null || widget.subThemeModel.issues!.isEmpty)) {
                                    return const NoDataBloc();
                                  }
                                  return GridView.builder(
                                      itemCount: widget.subThemeModel.issues?.length ?? 0,
                                      physics: const NeverScrollableScrollPhysics(),
                                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: spacing,
                                        mainAxisSpacing: spacing,
                                        childAspectRatio: aspecRatio,
                                      ),
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        var issue = widget.subThemeModel.issues![index];
                                        return GestureDetector(
                                          onTap: () {
                                            pushScreenWithNavBar(
                                              context,
                                              IssueDetailsScreen(issue: issue),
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
                                                    imageUrl: issue.imageUrl,
                                                    onErrorWidget: Image.asset(
                                                      AppImageAssets.photo2,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                                Positioned.fill(
                                                  child: Center(
                                                    child: Text(
                                                      issue.title,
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
