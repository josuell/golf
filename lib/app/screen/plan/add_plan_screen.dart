import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/plan_created_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/add_training_form.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/plan_added_card.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/plan_tab_nav.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:provider/provider.dart';

class AddPlanScreen extends StatefulWidget {
  final String navigationType;
  final DateTime start;
  final DateTime end;
  final VideoModel? selectVideo;

  const AddPlanScreen({
    super.key,
    this.navigationType = '',
    required this.start,
    required this.end,
    required this.selectVideo,
  });

  @override
  State<AddPlanScreen> createState() => _AddPlanScreenState();
}

class _AddPlanScreenState extends State<AddPlanScreen>
    with SingleTickerProviderStateMixin {
  TabController? tabController;
  late List<PlanCreatedModel> planList;
  bool showForm = true;
  bool isGetInfoLoading = true;
  UnderSubThemeModel? _underSubThemeModel;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
    if (widget.selectVideo != null) {
      _underSubThemeModel = UnderSubThemeModel(
        id: 0,
        uuid: "",
        title: widget.selectVideo!.title!,
        videoUuid: widget.selectVideo!.uuid,
        videoTitle: widget.selectVideo!.title!,
        videoUrl: widget.selectVideo!.videoUrl!,
        videoThumbnail: widget.selectVideo!.thumbnail!,
        videoDuration: widget.selectVideo!.duration!,
      );
    }
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      Future.wait([
        getMenuImportList(),
        getAddPlanHours(),
        getSectorTheme(),
      ]).then((onValue) {
        setState(() {
          isGetInfoLoading = false;
        });
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    tabController?.dispose();
  }

  Future<void> getMenuImportList() async {
    var provider = Provider.of<PlanProvider>(context, listen: false);
    await provider.getMenuImportList();
  }

  Future<void> getAddPlanHours() async {
    var provider = Provider.of<PlanProvider>(context, listen: false);
    await provider.getPlanHours();
  }

  Future<void> getSectorTheme() async {
    var provider = Provider.of<PlanProvider>(context, listen: false);
    await provider.getSectorThemeData();
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;

    return Consumer<PlanProvider>(
      builder: (context, planProvider, child) {
        SchedulerBinding.instance.addPostFrameCallback(
          (_) {
            if (planProvider.hasError) {
              planProvider.resetError();
              DialogUtils.showMessageDialog(
                context,
                text: word.taskUnresolved,
                dialogType: DialogType.error,
                primaryButtonText: word.ok,
                primaryButtonColor: ColorsPallete.green60,
                autoCloseOnPrimaryButtonClicked: true,
              );
            }
          },
        );
        return Scaffold(
          appBar: AppBar(
            toolbarHeight: 0,
          ),
          body: isGetInfoLoading
              ? const Center(
                  child: Loader(),
                )
              : LoaderWrapper(
                  isLoading: planProvider.isLoading,
                  child: SafeArea(
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 16,
                                ),
                                child: CustomAppBar(
                                  title: word.addTrainingPlural,
                                  onPressed: () {
                                    planProvider.clearPreCreatedPlanData();
                                  },
                                ),
                              ),
                              Expanded(
                                child: SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      Visibility(
                                        visible: planProvider
                                            .preCreatedPlanData.isNotEmpty,
                                        child: ListView.builder(
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemCount: planProvider
                                              .preCreatedPlanData.length,
                                          itemBuilder: (context, index) {
                                            return Container(
                                              margin: const EdgeInsets.only(
                                                bottom: 24,
                                              ),
                                              child: PlanAddedCard(
                                                video: _underSubThemeModel,
                                                planCreatedModel: planProvider
                                                    .preCreatedPlanData[index],
                                                onEdit: () {
                                                  planProvider.setEditingPlan(
                                                    index,
                                                    planProvider
                                                            .preCreatedPlanData[
                                                        index],
                                                  );
                                                },
                                                onDelete: () {
                                                  planProvider
                                                      .deletePresavedPlan(
                                                    index,
                                                  );
                                                },
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      Visibility(
                                        visible: showForm,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const SizedBox(height: 24),
                                              PlanTabNav(
                                                onInitialized: (controller) {
                                                  if (planProvider
                                                          .selectedPlan !=
                                                      null) {
                                                    controller.animateTo(
                                                        (planProvider
                                                                .selectedPlan!
                                                                .navigation
                                                                .trainingIndex) -
                                                            1);
                                                  }
                                                },
                                                tabBarViewContent: [
                                                  planProvider
                                                          .trainingDataPlan
                                                          .practice!
                                                          .first
                                                          .theme!
                                                          .isNotEmpty
                                                      ? AddTrainingForm(
                                                          video:
                                                              _underSubThemeModel,
                                                          navigationType:
                                                              PlanTrainingType
                                                                  .practice,
                                                          onCallback: () {
                                                            setState(() {
                                                              showForm = false;
                                                            });
                                                          },
                                                        )
                                                      : Center(
                                                          child:
                                                              Text(word.noData),
                                                        ),
                                                  planProvider
                                                          .trainingDataPlan
                                                          .parcours!
                                                          .first
                                                          .theme!
                                                          .isNotEmpty
                                                      ? AddTrainingForm(
                                                          video:
                                                              _underSubThemeModel,
                                                          navigationType:
                                                              PlanTrainingType
                                                                  .parcours,
                                                          onCallback: () {
                                                            setState(() {
                                                              showForm = false;
                                                            });
                                                          },
                                                        )
                                                      : Center(
                                                          child:
                                                              Text(word.noData),
                                                        ),
                                                  planProvider
                                                          .trainingDataPlan
                                                          .physics!
                                                          .first
                                                          .theme!
                                                          .isNotEmpty
                                                      ? AddTrainingForm(
                                                          video:
                                                              _underSubThemeModel,
                                                          navigationType:
                                                              PlanTrainingType
                                                                  .physics,
                                                          onCallback: () {
                                                            setState(() {
                                                              showForm = false;
                                                            });
                                                          },
                                                        )
                                                      : Center(
                                                          child:
                                                              Text(word.noData),
                                                        ),
                                                  planProvider
                                                          .trainingDataPlan
                                                          .other!
                                                          .first
                                                          .theme!
                                                          .isNotEmpty
                                                      ? AddTrainingForm(
                                                          video:
                                                              _underSubThemeModel,
                                                          navigationType:
                                                              PlanTrainingType
                                                                  .other,
                                                          onCallback: () {
                                                            setState(() {
                                                              showForm = false;
                                                            });
                                                          },
                                                        )
                                                      : Center(
                                                          child:
                                                              Text(word.noData),
                                                        ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                        visible: !showForm,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                          ),
                                          child: IconTextButton(
                                            text: word.addTraining,
                                            backgroundColor:
                                                ColorsPallete.blue60,
                                            isExpanded: false,
                                            onPressed: () {
                                              setState(() {
                                                showForm = true;
                                              });
                                            },
                                            iconHeight: 30,
                                            icon: const Center(
                                              child: Icon(
                                                FontAwesomeIcons.plus,
                                                size: 30,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 100,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Visibility(
                            visible: planProvider.preCreatedPlanData.isNotEmpty,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16,
                                horizontal: 24,
                              ),
                              decoration: BoxDecoration(
                                color: ColorsPallete.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: CustomButton(
                                backgroundColor: ColorsPallete.green60,
                                borderColor: ColorsPallete.green60,
                                text: Text(
                                  word.validatePlanning.toUpperCase(),
                                  style: textTheme.labelLarge!.copyWith(
                                    color: ColorsPallete.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                onPressed: () async {
                                  await planProvider
                                      .createPlan(
                                    planProvider.preCreatedPlanData,
                                  )
                                      .then((value) async {
                                    await Future.wait(
                                      [
                                        planProvider.getPlans(
                                          startDate: widget.start,
                                          endDate: widget.end,
                                        ),
                                        planProvider.getTrainingsOfTheDay(
                                          date: DateTime.now(),
                                        ),
                                      ],
                                    );

                                    planProvider.clearPreCreatedPlanData();
                                    Navigator.of(context).pop();
                                  });
                                },
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }
}
