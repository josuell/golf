import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_created_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/plan_added_list.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/add_training_form.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/plan_added_card.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/tab_nav.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:provider/provider.dart';

class AddPlanScreen extends StatefulWidget {
  final String navigationType;

  const AddPlanScreen({
    super.key,
    this.navigationType = '',
  });

  @override
  State<AddPlanScreen> createState() => _AddPlanScreenState();
}

class _AddPlanScreenState extends State<AddPlanScreen>
    with SingleTickerProviderStateMixin {
  TabController? tabController;
  late List<PlanCreatedModel> planList;
  bool showForm = true;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    tabController?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;

    return Consumer<PlanProvider>(
      builder: (context, planProvider, child) {
        print("datetime: ${planProvider.selectedDate}");
        return LoaderWrapper(
          isLoading: planProvider.isLoading,
          child: Scaffold(
            body: SafeArea(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Column(
                      children: [
                        CustomAppBar(title: word.addTraining),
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
                                    itemCount:
                                        planProvider.preCreatedPlanData.length,
                                    itemBuilder: (context, index) {
                                      print(
                                          "date : ${planProvider.preCreatedPlanData[index].date}");
                                      return Column(
                                        children: [
                                          PlanAddedCard(
                                            daytime:
                                                FormatStringUtils.formatDate(
                                              planProvider
                                                  .preCreatedPlanData[index]
                                                  .date
                                                  .toString(),
                                            ),
                                            navigationType: 'PRACTICE',
                                            sectorTitle: planProvider
                                                .preCreatedPlanData[index]
                                                .sectorPlanModel
                                                .title,
                                            themeTitle: planProvider
                                                .preCreatedPlanData[index]
                                                .theme!
                                                .title,
                                            duration: planProvider
                                                .preCreatedPlanData[index]
                                                .duration,
                                            index: index,
                                            planCreatedModel: planProvider
                                                .preCreatedPlanData[index],
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                                Visibility(
                                  visible:
                                      showForm || planProvider.onEditingPlan,
                                  child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 24),
                                          TabNav(
                                            tabBarViewContent: [
                                              AddTrainingForm(
                                                navigationType: "Practice",
                                                onCallback: () {
                                                  setState(() {
                                                    showForm = false;
                                                  });
                                                },
                                              ),
                                              Container(),
                                              Container(),
                                              Container(),
                                            ],
                                          ),
                                        ],
                                      )),
                                ),
                                const SizedBox(
                                  height: 24,
                                ),
                                IconTextButton(
                                  text: "AJOUTER UN ENTRAINEMENT",
                                  onPressed: () {
                                    setState(() {
                                      showForm = true;
                                    });
                                  },
                                  icon: const Icon(
                                    FontAwesomeIcons.plus,
                                  ),
                                ),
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
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 16, horizontal: 24),
                      decoration: BoxDecoration(
                          color: ColorsPallete.white,
                          borderRadius: BorderRadius.circular(8)),
                      child: CustomButton(
                          backgroundColor: ColorsPallete.green60,
                          borderColor: ColorsPallete.green60,
                          text: Text(
                            "VALIDER MON PLANNING",
                            style: textTheme.labelLarge!.copyWith(
                                color: ColorsPallete.white,
                                fontWeight: FontWeight.w700),
                          ),
                          onPressed: () async {
                            await planProvider.createPlan(
                              planProvider.preCreatedPlanData,
                            );
                          }),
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
