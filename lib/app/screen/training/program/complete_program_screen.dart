import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/constants/tab_bar_constants.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/models/purchase/purchase_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_plan_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/sub_program_model.dart';
import 'package:inside_golf_mobile/app/screen/purchase/purchase_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/program/program_step_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/coach_container.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class CompleteProgram extends StatefulWidget {
  final SubProgramModel programModel;
  const CompleteProgram({
    super.key,
    required this.programModel,
  });

  @override
  State<CompleteProgram> createState() => _CompleteProgramState();
}

class _CompleteProgramState extends State<CompleteProgram> {
  @override
  void initState() {
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      fetchPlan();
    });
  }

  bool onError = false;
  fetchPlan({bool refetchOnNull = false}) async {
    setState(() {
      onError = false;
    });
    try {
      var provider = Provider.of<ProgramProvider>(context, listen: false);
      if (widget.programModel.plans == null || refetchOnNull == true) {
        await provider.getCompletePlan(widget.programModel);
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
                      fetchPlan(refetchOnNull: true);
                    },
                  ));
        }
      });
      return LoaderWrapper(
        isLoading: provider.isOnLoading,
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              children: [
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      fetchPlan(refetchOnNull: true);
                    },
                    color: Colors.white,
                    backgroundColor: ColorsPallete.green60,
                    displacement: 50,
                    edgeOffset: 10,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 177,
                            width: double.maxFinite,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                CustomCachedImage(
                                  imageUrl: widget.programModel.imageUrl,
                                  onErrorWidget: Image.asset(
                                    AppImageAssets.photo2,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned.fill(
                                    child: Center(
                                  child: Container(
                                      padding: const EdgeInsets.only(top: 30),
                                      width: MediaQuery.of(context).size.width,
                                      child: CustomAppBar(
                                        title: widget.programModel.name[0]
                                                .toUpperCase() +
                                            widget.programModel.name
                                                .substring(1)
                                                .toLowerCase(),
                                        isWhite: true,
                                      )),
                                ))
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.programModel.description,
                                  overflow: TextOverflow.clip,
                                  style: textTheme.displayMedium!
                                      .copyWith(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      color: ColorsPallete.blue),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            child: CoachContainer(
                                              coaches: widget.programModel
                                                      .details?.coachs ??
                                                  [],
                                            ),
                                          ),
                                          verticalDivider(),
                                          const SizedBox(
                                            width: 8,
                                          ),
                                          Text(
                                            "${word.steps[0].toUpperCase() + word.steps.substring(1)} : ${widget.programModel.plans?.length.toString() ?? "0"}",
                                            style: textTheme.displayLarge!
                                                .copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 8,
                                          ),
                                          verticalDivider(),
                                          const SizedBox(
                                            width: 8,
                                          ),
                                          SvgPicture.asset(
                                            AppIconAssets.browserIcon,
                                            height: 15,
                                            width: 17,
                                            fit: BoxFit.cover,
                                          ),
                                          const SizedBox(
                                            width: 8,
                                          ),
                                          Text(
                                            FormatStringUtils.formatDuration(
                                              widget.programModel
                                                  .programDuration(),
                                            ),
                                            style: textTheme.displayLarge!
                                                .copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(word.realize,
                                              style: textTheme.displayMedium),
                                          const SizedBox(
                                            width: 6,
                                          ),
                                          Expanded(child:
                                              Builder(builder: (context) {
                                            var percent = widget.programModel
                                                .percentCompleted()
                                                .round();
                                            return Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                Text(
                                                  "$percent%",
                                                  style: textTheme
                                                      .displayMedium!
                                                      .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    color:
                                                        ColorsPallete.orange60,
                                                  ),
                                                ),
                                                LinearPercentIndicator(
                                                  lineHeight: 15,
                                                  backgroundColor: Colors.white,
                                                  percent: percent / 100,
                                                  barRadius:
                                                      const Radius.circular(8),
                                                  progressColor:
                                                      ColorsPallete.orange60,
                                                )
                                              ],
                                            );
                                          })),
                                          const SizedBox(
                                            width: 6,
                                          ),
                                          Text(word.realize2,
                                              style: textTheme.displayMedium),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 8,
                                ),
                                Column(
                                  children: List.generate(
                                      widget.programModel.plans?.length ?? 0,
                                      (index) {
                                    return Container(
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 8),
                                        child: stepContainer(
                                            textTheme: textTheme,
                                            word: word,
                                            plan: widget
                                                .programModel.plans![index]));
                                  }),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  height: 192,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(.18),
                          spreadRadius: 5,
                          blurRadius: 7,
                          offset: const Offset(0, -8))
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomTextButton(
                          text: word.buyFormation,
                          onPressed: () => pushWithNavBar(context,
                                  MaterialPageRoute(builder: (_) {
                                return PurchaseScreen(
                                  title: "Formation name",
                                  leading: Container(
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: Colors.white, width: 1)),
                                    child: const CustomCachedImage(
                                      imageUrl: "",
                                    ),
                                  ),
                                  children: [
                                    PurchaseModel(
                                      value: 0,
                                      child: Text(
                                        "programme",
                                        style:
                                            textTheme.displayMedium!.copyWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                    )
                                  ],
                                );
                              }))),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomTextButton(
                          text: word.toSubscribe,
                          backgroundColor: ColorsPallete.blue80,
                          onPressed: () {
                            var provider = Provider.of<HelperProvider>(context,
                                listen: false);
                            var tabController = provider.controller;
                            if (tabController != null) {
                              tabController
                                  .jumpToTab(MainBottomTabbarConstants.profil);
                              provider
                                  .jumpToTab(ProfilTabbarConstants.subscribe);
                            }
                          })
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget verticalDivider() {
    return Container(
      height: 20,
      width: 1,
      color: ColorsPallete.blue80,
    );
  }

  Widget stepContainer(
      {required TextTheme textTheme,
      required AppLocalizations word,
      required ProgramPlanModel plan}) {
    return GestureDetector(
      onTap: () {
        pushScreenWithNavBar(
            context, ProgramStepScreen(completeProgramNstep: plan));
      },
      child: SizedBox(
        height: 120,
        width: double.maxFinite,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 104,
              height: 104,
              child: Stack(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CustomCachedImage(
                    imageUrl: plan.imageUrl,
                    onErrorWidget: Image.asset(AppImageAssets.step),
                  ),
                ),
                Positioned.fill(
                    child: Visibility(
                  visible: true,
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: ColorsPallete.blue80.withOpacity(.6)),
                    child: Center(
                      child: SvgPicture.asset(AppIconAssets.lockIcon2),
                    ),
                  ),
                ))
              ]),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plan.name,
                      style: textTheme.displayLarge!.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Expanded(
                      child: LayoutBuilder(builder: (context, constraints) {
                        return Wrap(
                          alignment: WrapAlignment.start,
                          children:
                              List.generate(plan.improvements.length, (index) {
                            return SizedBox(
                              width: constraints.maxWidth / 2,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const Icon(
                                    FontAwesomeIcons.circleCheck,
                                    size: 8,
                                    color: ColorsPallete.green60,
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Expanded(
                                    child: Text(
                                      plan.improvements[index],
                                      style: textTheme.displayMedium,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  )
                                ],
                              ),
                            );
                          }),
                        );
                      }),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                AppIconAssets.browserIcon,
                                height: 15,
                                fit: BoxFit.cover,
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Expanded(
                                child: Text(
                                  "${FormatStringUtils.formatDuration(plan.planDuration())} min",
                                  style: textTheme.displayMedium!.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  AppIconAssets.starIcon2,
                                  width: 12,
                                  height: 12,
                                  fit: BoxFit.cover,
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Expanded(
                                  child: Text(
                                    word.addToFavorites,
                                    overflow: TextOverflow.clip,
                                    style: textTheme.displayMedium!
                                        .copyWith(color: ColorsPallete.grey60),
                                  ),
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
