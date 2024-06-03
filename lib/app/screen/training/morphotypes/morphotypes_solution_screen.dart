import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/morphotypes_provider.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/trajectory_model.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class MorphotypesDetailsScreen extends StatefulWidget {
  final TrajectoryModel trajectory;
  const MorphotypesDetailsScreen({super.key, required this.trajectory});

  @override
  State<MorphotypesDetailsScreen> createState() =>
      _MorphotypesDetailsScreenState();
}

class _MorphotypesDetailsScreenState extends State<MorphotypesDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<MorphotypesProvider>(builder: (context, provider, child) {
      return LoaderWrapper(
        isLoading: provider.onLoading,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                CustomAppBar(title: widget.trajectory.title),
                const SizedBox(
                  height: 13,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const VideoWidget(
                          videoId: "",
                          defaultImageUrl: "",
                        ),
                        Container(
                          color: ColorsPallete.blue80,
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: IconTextButton(
                                      height: 26,
                                      iconHeight: 20,
                                      backgroundColor: Colors.transparent,
                                      icon: SvgPicture.asset(
                                        AppIconAssets.whiteCalendar,
                                        fit: BoxFit.cover,
                                        width: 12,
                                        height: 12,
                                      ),
                                      isUpperCase: false,
                                      isExpanded: false,
                                      textAlign: TextAlign.start,
                                      alignment: MainAxisAlignment.start,
                                      text: word.addToMyPlan,
                                      style: textTheme.displaySmall!.copyWith(
                                          fontSize:
                                              MediaQuery.sizeOf(context).width /
                                                  35),
                                      onPressed: () {},
                                      padding: EdgeInsets.zero,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                  Expanded(
                                    child: IconTextButton(
                                      height: 26,
                                      iconHeight: 12,
                                      icon: SvgPicture.asset(
                                        AppIconAssets.starIcon2,
                                        fit: BoxFit.cover,
                                        width: 10,
                                        height: 10,
                                      ),
                                      padding: EdgeInsets.zero,
                                      isUpperCase: false,
                                      isExpanded: false,
                                      textAlign: TextAlign.end,
                                      alignment: MainAxisAlignment.end,
                                      text: word.addToFavorites,
                                      fontWeight: FontWeight.normal,
                                      style: textTheme.displaySmall!.copyWith(
                                          fontSize:
                                              MediaQuery.sizeOf(context).width /
                                                  35),
                                      backgroundColor: Colors.transparent,
                                      onPressed: () {},
                                    ),
                                  )
                                ],
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              Row(
                                children: [
                                  const NetworkCircleAvatar(
                                    imageUrl: "",
                                    borderColor: Colors.transparent,
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        word.pro,
                                        style: textTheme.displayMedium!
                                            .copyWith(color: Colors.white),
                                      ),
                                      Text(
                                        "Dustin Johnson",
                                        style: textTheme.displayMedium!
                                            .copyWith(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold),
                                      )
                                    ],
                                  )
                                ],
                              ),
                              ExpandedTextsBloc(
                                leading: Row(
                                  children: [
                                    const Icon(
                                      FontAwesomeIcons.check,
                                      color: ColorsPallete.green60,
                                      size: 12,
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(word.size,
                                        style:
                                            textTheme.displayMedium!.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ))
                                  ],
                                ),
                                ending: Text(
                                  "1m90",
                                  style: textTheme.displayMedium!
                                      .copyWith(color: Colors.white),
                                ),
                                addDivider: false,
                              ),
                              ExpandedTextsBloc(
                                leading: Row(
                                  children: [
                                    const Icon(
                                      FontAwesomeIcons.check,
                                      color: ColorsPallete.green60,
                                      size: 12,
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(word.flexibility,
                                        style:
                                            textTheme.displayMedium!.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ))
                                  ],
                                ),
                                ending: Wrap(
                                    spacing: 5,
                                    children: List.generate(
                                        5,
                                        (index) => SvgPicture.asset(
                                              AppIconAssets.starIcon,
                                              width: 17,
                                              height: 17,
                                              fit: BoxFit.cover,
                                            ))),
                                addDivider: false,
                              ),
                              ExpandedTextsBloc(
                                leading: Row(
                                  children: [
                                    const Icon(
                                      FontAwesomeIcons.check,
                                      color: ColorsPallete.green60,
                                      size: 12,
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(word.power,
                                        style:
                                            textTheme.displayMedium!.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ))
                                  ],
                                ),
                                ending: Wrap(
                                    spacing: 5,
                                    children: List.generate(
                                        5,
                                        (index) => SvgPicture.asset(
                                              AppIconAssets.starIcon,
                                              width: 17,
                                              height: 17,
                                              fit: BoxFit.cover,
                                            ))),
                                addDivider: false,
                              ),
                              ExpandedTextsBloc(
                                leading: Row(
                                  children: [
                                    const Icon(
                                      FontAwesomeIcons.check,
                                      color: ColorsPallete.green60,
                                      size: 12,
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(word.clubSpeed,
                                        style:
                                            textTheme.displayMedium!.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ))
                                  ],
                                ),
                                ending: Text(
                                  "125 miles",
                                  style: textTheme.displayMedium!
                                      .copyWith(color: Colors.white),
                                ),
                                addDivider: false,
                              ),
                              ExpandedTextsBloc(
                                leading: Row(
                                  children: [
                                    const Icon(
                                      FontAwesomeIcons.check,
                                      color: ColorsPallete.green60,
                                      size: 12,
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(word.trajectoryTrend,
                                        style:
                                            textTheme.displayMedium!.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ))
                                  ],
                                ),
                                ending: Text(
                                  "Fade",
                                  style: textTheme.displayMedium!
                                      .copyWith(color: Colors.white),
                                ),
                                addDivider: false,
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              const Divider(
                                color: Colors.white,
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Text(
                                word.description,
                                style: textTheme.displayLarge!.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
                                style: textTheme.displayMedium!
                                    .copyWith(color: Colors.white),
                              )
                            ],
                          ),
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
