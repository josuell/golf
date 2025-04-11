import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/constants/physic_constants.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_home_provider.dart';
import 'package:inside_golf_mobile/app/models/testing/home/stats_value_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_refact.dart';
import 'package:inside_golf_mobile/app/screen/testing/models/percent_testing_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/physic_report_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/start_physic_testing.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/widget/practice_sector_game.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/home_header_page.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import '../../../../utils/dialog_utils.dart';
import '../widget/tube_chart.dart';

class PhysicsHomeScreen extends StatefulWidget {
  const PhysicsHomeScreen({super.key});

  @override
  State<PhysicsHomeScreen> createState() => _PhysicsHomeScreenState();
}

class _PhysicsHomeScreenState extends State<PhysicsHomeScreen> {
  List<PhysicRefact>? result;

  @override
  void initState() {
    super.initState();
    var provider = Provider.of<TestingHomeProvider>(context, listen: false);
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) async {
      await provider.getAverageTestingPhysic();
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: ColorsPallete.blue80,
      appBar: AppBar(
        backgroundColor: ColorsPallete.blue80,
        toolbarHeight: 0,
        scrolledUnderElevation: 0,
      ),
      body: Consumer<TestingHomeProvider>(builder: (context, provider, _) {
        SchedulerBinding.instance.addPersistentFrameCallback((_) {
          if (provider.hasError) {
            provider.setErrorState(false);
            DialogUtils.showMessageDialog(
              context,
              text: word.unexpectedError,
              dialogType: DialogType.error,
            );
          }
        });
        return SafeArea(
          child: provider.isLoading
              ? const Center(child: Loader())
              : RefreshIndicator(
                  color: ColorsPallete.green50,
                  backgroundColor: Colors.white,
                  edgeOffset: 5,
                  displacement: 50,
                  onRefresh: () async {
                    provider.getAverageTestingPhysic();
                  },
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          color: ColorsPallete.blue80,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Column(
                              children: [
                                const Gap(75),
                                HomeHeaderPage(
                                  thumbnail: SvgPicture.asset(
                                    AppIconAssets.physicIcon,
                                    height: 73,
                                    colorFilter: const ColorFilter.mode(
                                      Colors.white,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  percentValue: provider.resultPhysic.map((physic) {
                                    return PercentTestingModel(
                                      value: physic.average,
                                      color: (physic.average < 25)
                                          ? ColorsPallete.red40
                                          : (physic.average < 50)
                                              ? ColorsPallete.orange60
                                              : (physic.average < 75)
                                                  ? ColorsPallete.yellow80
                                                  : ColorsPallete.green90,
                                      label: physic.typeTestName,
                                      percent: physic.average,
                                    );
                                  }).toList(),
                                  title: word.physical,
                                  value: provider.avaragePhysic,
                                  index: "%",
                                ),
                                const Gap(16),
                                CustomTextButton(
                                  text: word.startTest,
                                  onPressed: () {
                                    ConstantValue.currentTabIndex = ConstantValue.detailsScreenIndex;
                                    pushWithoutNavBar(
                                      context,
                                      MaterialPageRoute(
                                        settings: const RouteSettings(name: PhysicConstants.startPhysicTesting),
                                        builder: (_) => const StartPhysicTesting(),
                                      ),
                                    ).then((value) {
                                      ConstantValue.currentTabIndex = ConstantValue.testingIndex;
                                    });
                                  },
                                ),
                                const Gap(16),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          color: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: ListView.builder(
                              itemCount: provider.resultPhysic.length,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (BuildContext ctx, int index) {
                                return Column(
                                  children: [
                                    statScreen(
                                        provider: provider,
                                        word: word,
                                        indexTest: index,
                                        title: provider.resultPhysic[index].typeTestName,
                                        average: provider.resultPhysic[index].average,
                                        textColor: ColorsPallete.blue70,
                                        topChartTitle: (index == 0) ? word.mph : "",
                                        nameImage: provider.resultPhysic[index].imageUrl ?? '',
                                        dataStat: provider.resultPhysic[index].data.map((stat) {
                                          return StatsValueModel(
                                              reference: stat.reference,
                                              value: stat.value,
                                              index: (index == 0) ? word.mph : '%',
                                              shortName: stat.shortName);
                                        }).toList(),
                                        barem: provider.resultPhysic[index].average.toInt(),
                                        bottomChartTitle: "",
                                        dataReference: index == 0 ? [0, 20, 40, 50, 70, 90, 100, 120] : [0, 20, 40, 50, 70, 90, 100],
                                        spaceBetweenTube: (index == 1) ? 45 : 68),
                                    const Gap(24),
                                  ],
                                );
                              }),
                        ),
                      ],
                    ),
                  ),
                ),
        );
      }),
    );
  }

  Widget statScreen({
    required TestingHomeProvider provider,
    required AppLocalizations word,
    required int indexTest,
    required String title,
    required double average,
    required double spaceBetweenTube,
    required Color textColor,
    required String topChartTitle,
    required String nameImage,
    required String bottomChartTitle,
    required int barem,
    required List<StatsValueModel> dataStat,
    required List<int> dataReference,
  }) {
    return SizedBox(
      height: 300,
      width: MediaQuery.of(context).size.width,
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: InkWell(
              onTap: () {
                bool isIndexTestFirst = indexTest == 0;
                String titleReport = isIndexTestFirst ? "${word.report} ${word.speed}" : "${word.report} $title ";
                provider.getBalance(title.toLowerCase()).then((onValue) {
                  if (provider.physicReport != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PhysicReportScreen(
                          isFromHome: true,
                          physicReport: provider.physicReport,
                          title: titleReport,
                          totalHcpLevel: isIndexTestFirst
                              ? const [
                                  '',
                                  '0Hcp',
                                  '5Hcp',
                                  '10Hcp',
                                  '15Hcp',
                                  '20Hcp',
                                  '25Hcp',
                                  '30Hcp',
                                  '36 et +',
                                ]
                              : const ['', '', ''],
                          isSpeed: isIndexTestFirst,
                        ),
                      ),
                    );
                  } else {
                    provider.resetErrorValue();
                    DialogUtils.showMessageDialog(
                      context,
                      text: word.noDataAvailable,
                      dialogType: DialogType.info,
                    );
                  }
                });
              },
              child: PracticeSectorGame(
                title: title,
                value: "${average < 100 ? average.toStringAsFixed(1) : average.toStringAsFixed(0)}%",
                color: textColor,
                maxLineTitle: 1,
                indicatorColors: (average < 50)
                    ? ColorsPallete.red40
                    : (average < 75)
                        ? ColorsPallete.orange60
                        : ColorsPallete.green90,
                titleStyle: Theme.of(context).textTheme.displayLarge!.copyWith(
                      overflow: TextOverflow.ellipsis,
                      fontSize: 18,
                      color: textColor,
                    ),
                image: Image.network(
                  nameImage,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          Flexible(
            flex: 4,
            child: TubeChart(
              isPhysic: true,
              containerHeight: 300,
              dataValues: dataStat,
              topYAxis: topChartTitle,
              bottomYAxis: bottomChartTitle,
              barremPosition: barem,
              primaryColor: textColor,
              refenceValues: dataReference,
              tubeSpace: spaceBetweenTube,
            ),
          ),
        ],
      ),
    );
  }
}
