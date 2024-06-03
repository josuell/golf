import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/morphotypes_provider.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/morphotype_metadata_model.dart';
import 'package:inside_golf_mobile/app/models/training/morphotypes/trajectory_model.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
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
  bool onError = false;

  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();
  final ValueNotifier<bool> _isRefreshing = ValueNotifier<bool>(false);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      fetchDetails();
    });
  }

  fetchDetails() async {
    try {
      setState(() {
        onError = false;
      });
      var provider = Provider.of<MorphotypesProvider>(context, listen: false);
      await provider.getDetails(trajectory: widget.trajectory);
    } catch (e) {
      setState(() {
        onError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<MorphotypesProvider>(builder: (context, provider, child) {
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
              primaryButtonAction: () {
                fetchDetails();
              },
            ),
          );
        }
      });
      return LoaderWrapper(
        isLoading: provider.onLoading,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                CustomAppBar(title: widget.trajectory.title),
                const SizedBox(
                  height: 8,
                ),
                Expanded(
                  child: NotificationListener<OverscrollIndicatorNotification>(
                    onNotification: (overscroll) {
                      overscroll.disallowIndicator();
                      return false;
                    },
                    child: NotificationListener<OverscrollNotification>(
                      onNotification: (overscroll) {
                        if (overscroll.overscroll < 0 && !_isRefreshing.value) {
                          _refreshIndicatorKey.currentState!.show();
                        }
                        return false;
                      },
                      child: RefreshIndicator(
                        key: _refreshIndicatorKey,
                        onRefresh: () async {
                          fetchDetails();
                        },
                        color: Colors.white,
                        backgroundColor: ColorsPallete.green60,
                        displacement: 0,
                        edgeOffset: 10,
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              VideoWidget(
                                videoId:
                                    widget.trajectory.details?.videoUrl ?? "",
                                defaultImageUrl:
                                    widget.trajectory.details?.thumbnail ?? "",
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
                                            style: textTheme.displaySmall!
                                                .copyWith(
                                                    fontSize: MediaQuery.sizeOf(
                                                                context)
                                                            .width /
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
                                            style: textTheme.displaySmall!
                                                .copyWith(
                                                    fontSize: MediaQuery.sizeOf(
                                                                context)
                                                            .width /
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
                                        NetworkCircleAvatar(
                                          imageUrl: widget.trajectory.details
                                                  ?.professionalImageUrl ??
                                              "",
                                          borderColor: Colors.transparent,
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              word.pro,
                                              style: textTheme.displayMedium!
                                                  .copyWith(
                                                      color: Colors.white),
                                            ),
                                            Text(
                                              widget.trajectory.details
                                                      ?.professionalName ??
                                                  "",
                                              style: textTheme.displayMedium!
                                                  .copyWith(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.bold),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                    Column(
                                      children: List.generate(
                                          widget.trajectory.details?.metadata
                                                  .length ??
                                              0, (index) {
                                        var metadata = widget.trajectory
                                            .details!.metadata[index];
                                        return ExpandedTextsBloc(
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
                                              Text(metadata.text,
                                                  style: textTheme
                                                      .displayMedium!
                                                      .copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ))
                                            ],
                                          ),
                                          ending: metadata.type ==
                                                  MorphotypeMetaDataType.text
                                              ? Text(
                                                  metadata.value.toString(),
                                                  style: textTheme
                                                      .displayMedium!
                                                      .copyWith(
                                                          color: Colors.white),
                                                )
                                              : Wrap(
                                                  spacing: 5,
                                                  children: List.generate(
                                                      metadata.value as int,
                                                      (index) =>
                                                          SvgPicture.asset(
                                                            AppIconAssets
                                                                .starIcon,
                                                            width: 17,
                                                            height: 17,
                                                            fit: BoxFit.cover,
                                                          ))),
                                          addDivider: false,
                                        );
                                      }),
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
                                      widget.trajectory.details?.description ??
                                          "",
                                      style: textTheme.displayMedium!
                                          .copyWith(color: Colors.white),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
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
