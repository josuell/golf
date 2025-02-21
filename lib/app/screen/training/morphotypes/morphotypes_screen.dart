import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/morphotypes_provider.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/category_model.dart';
import 'package:inside_golf_mobile/app/screen/training/morphotypes/morhpotypes_trajectories_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/insert_widget.dart';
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

class MorphotypesScreen extends StatefulWidget {
  final MorphotypeCategoryModel category;
  const MorphotypesScreen({super.key, required this.category});

  @override
  State<MorphotypesScreen> createState() => _MorphotypesScreenState();
}

class _MorphotypesScreenState extends State<MorphotypesScreen> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      fetchMorphotypes();
    });
  }

  Future<void> fetchMorphotypes() async {
    var provider = Provider.of<MorphotypesProvider>(context, listen: false);
    await provider.getMorphotypes(category: widget.category);
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<MorphotypesProvider>(builder: (context, provider, child) {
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
            primaryButtonAction: (ctx) {
              fetchMorphotypes();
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
                  title: "${word.morphotypes} ${widget.category.title}",
                ),
                const SizedBox(
                  height: 16,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        RefreshIndicator(
                          onRefresh: () async {
                            fetchMorphotypes();
                          },
                          color: Colors.white,
                          backgroundColor: ColorsPallete.green60,
                          displacement: 0,
                          edgeOffset: 10,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Builder(builder: (context) {
                              final width = MediaQuery.of(context).size.width;
                              const height = 162;
                              const double spacing = 16;
                              final aspectRatio = ((width - spacing)) / height;
                              if (!provider.isLoading && (widget.category.morphotypes == null || widget.category.morphotypes!.isEmpty)) {
                                return const NoDataBloc();
                              }
                              return GridView.builder(
                                  itemCount: widget.category.morphotypes?.length ?? 0,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 1,
                                    mainAxisSpacing: spacing,
                                    childAspectRatio: aspectRatio,
                                  ),
                                  itemBuilder: (context, index) {
                                    var morphotype = widget.category.morphotypes![index];
                                    return InsertWidget(
                                        background: CustomCachedImage(
                                          imageUrl: morphotype.imageUrl,
                                          onErrorWidget: Image.asset(
                                            AppImageAssets.photo2,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        text: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              SizedBox(
                                                width: MediaQuery.of(context).size.width / 2,
                                                child: Text(
                                                  morphotype.title,
                                                  textAlign: TextAlign.center,
                                                  overflow: TextOverflow.clip,
                                                  style: textTheme.titleSmall!.copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        onInsertPressed: () => pushScreenWithNavBar(
                                            context,
                                            MorphotypesTrajectoriesScreen(
                                              morphotype: morphotype,
                                            )),
                                        value: null);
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
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
