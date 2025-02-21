import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/morphotypes_provider.dart';
import 'package:inside_golf_mobile/app/screen/training/morphotypes/morphotypes_screen.dart';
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

class MorphotypesCategoriesScreen extends StatefulWidget {
  const MorphotypesCategoriesScreen({super.key});

  @override
  State<MorphotypesCategoriesScreen> createState() => _MorphotypesCategoriesScreenState();
}

class _MorphotypesCategoriesScreenState extends State<MorphotypesCategoriesScreen> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      fetchCategories();
    });
  }

  fetchCategories() async {
    var provider = Provider.of<MorphotypesProvider>(context, listen: false);
    await provider.getCategories();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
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
              fetchCategories();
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
                CustomAppBar(title: word.morphotypes),
                const SizedBox(height: 16),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        RefreshIndicator(
                          onRefresh: provider.getCategories,
                          color: Colors.white,
                          backgroundColor: ColorsPallete.green60,
                          displacement: 0,
                          edgeOffset: 10,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Builder(builder: (context) {
                              final width = MediaQuery.of(context).size.width;
                              const height = 214;
                              const double spacing = 16;
                              final aspectRatio = ((width - spacing) / 2) / height;
                              if (provider.categories.isEmpty && !provider.isLoading) {
                                return const NoDataBloc();
                              }
                              return GridView.builder(
                                  itemCount: provider.categories.length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: spacing,
                                    crossAxisSpacing: spacing,
                                    childAspectRatio: aspectRatio,
                                  ),
                                  itemBuilder: (context, index) {
                                    var category = provider.categories[index];
                                    return InsertWidget(
                                      background: CustomCachedImage(
                                        imageUrl: category.imageUrl,
                                        onErrorWidget: Image.asset(
                                          AppImageAssets.photo2,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      text: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Center(
                                          child: Text(
                                            category.title,
                                            textAlign: TextAlign.center,
                                            overflow: TextOverflow.clip,
                                            style: textTheme.titleSmall!.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      onInsertPressed: () {
                                        pushScreenWithNavBar(
                                            context,
                                            MorphotypesScreen(
                                              category: category,
                                            ));
                                      },
                                      value: null,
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
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
