import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/user/provider/coach_provider.dart';
import 'package:inside_golf_mobile/app/models/training/videos/enum_category_type.dart';
import 'package:inside_golf_mobile/app/screen/training/videos/list_videos_screen.dart';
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

class ProCategoriesScreen extends StatefulWidget {
  final String appBarTitle;

  const ProCategoriesScreen({
    super.key,
    required this.appBarTitle,
  });

  @override
  State<ProCategoriesScreen> createState() => _ProCategoriesScreenState();
}

class _ProCategoriesScreenState extends State<ProCategoriesScreen> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      CoachProvider coachProvider =
          Provider.of<CoachProvider>(context, listen: false);
      await coachProvider.getAllCoaches();
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<CoachProvider>(
      builder: (context, coachProvider, _) {
        SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
          if (coachProvider.hasError) {
            coachProvider.resetError();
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
                  coachProvider.getAllCoaches();
                },
              ),
            );
          }
        });
        return LoaderWrapper(
          isLoading: coachProvider.isLoading,
          child: Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  CustomAppBar(
                    title: widget.appBarTitle[0].toUpperCase() +
                        widget.appBarTitle.substring(1).toLowerCase(),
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
                              coachProvider.searchCoach(value);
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
                            widget.appBarTitle,
                            style: textTheme.titleSmall!.copyWith(fontSize: 16),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Expanded(
                            child: RefreshIndicator(
                              onRefresh: () async {
                                coachProvider.getAllCoaches();
                              },
                              color: Colors.white,
                              backgroundColor: ColorsPallete.green60,
                              displacement: 0,
                              edgeOffset: 10,
                              child: coachProvider.coachSearch.isEmpty &&
                                      !coachProvider.isLoading
                                  ? const NoDataBloc()
                                  : ListView.builder(
                                      itemCount:
                                          coachProvider.coachSearch.length,
                                      itemBuilder: ((context, index) {
                                        var element =
                                            coachProvider.coachSearch[index];
                                        return GestureDetector(
                                          onTap: () {
                                            coachProvider
                                                .setCoachVideoList(element);
                                            pushScreenWithNavBar(
                                              context,
                                              ListVideosScreen(
                                                title: element.fullname!,
                                                addPrefix: true,
                                                categoryType: CategoryType.pro,
                                                coachModel: element,
                                              ),
                                            );
                                          },
                                          child: Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 8),
                                              height: 162,
                                              child: Stack(
                                                fit: StackFit.expand,
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                    child: CustomCachedImage(
                                                      imageUrl:
                                                          element.imageUrl!,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            bottom: 16),
                                                    child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      children: [
                                                        Text(
                                                          element.firstname!
                                                              .toUpperCase(),
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .titleMedium!
                                                                  .copyWith(
                                                                    color: Colors
                                                                        .white,
                                                                  ),
                                                        ),
                                                        const SizedBox(
                                                          height: 10,
                                                        ),
                                                        Text(
                                                          element.lastname!,
                                                          style: Theme.of(
                                                                  context)
                                                              .textTheme
                                                              .displayMedium!
                                                              .copyWith(
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              )),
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
      },
    );
  }
}
