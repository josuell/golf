import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/physic_constants.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/physic_testing_provider.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_home_provider.dart';
import 'package:inside_golf_mobile/app/models/testing/home/stats_value_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_refact.dart';
import 'package:inside_golf_mobile/app/screen/testing/models/percent_testing_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/physic_report_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/start_physic_testing.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/widget/practice_sector_game.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/home_header_page.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../widgets/dialog/message_dialog.dart';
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
  void didUpdateWidget(covariant PhysicsHomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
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
        SchedulerBinding.instance.addPostFrameCallback(
          (timeStamp) {
            if (provider.hasError) {
              DialogUtils.showMessageDialog(
                context,
                text: word.taskUnresolved,
                dialogType: DialogType.error,
                primaryButtonText: word.unexpectedError,
                autoCloseOnPrimaryButtonClicked: true,
              );
            }
          },
        );
        return SafeArea(
          child: provider.isLoading
              ? const Center(child: Loader())
              : SingleChildScrollView(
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
                                      label: physic.typeTestName,
                                      percent: physic.average);
                                }).toList(),
                                title: word.physical,
                                value: provider.avaragePhysic,
                                index: "%",
                              ),
                              const Gap(16),
                              CustomTextButton(
                                text: word.startTest,
                                onPressed: () {
                                  var provider = Provider.of<PhysicTestingProvider>(
                                      context,
                                      listen: false);
                                  provider.getSkillList().then((onValue) =>
                                      pushWithoutNavBar(
                                          context,
                                          MaterialPageRoute(
                                              settings:
                                                  const RouteSettings(
                                                      name: PhysicConstants
                                                          .startPhysicTesting),
                                              builder: (_) => StartPhysicTesting(
                                                  test: provider.tests))));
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
                                      topChartTitle: (index == 0) ? "Mph" : "",
                                      nameImage:
                                          provider.resultPhysic[index].imageUrl ?? '',
                                      dataStat:
                                          provider.resultPhysic[index].data.map((stat) {
                                        return StatsValueModel(
                                            reference: stat.reference,
                                            value: stat.value,
                                            index: (index == 0) ? 'mph' : '%');
                                      }).toList(),
                                      barem: provider.resultPhysic[index].average.toInt(),
                                      bottomChartTitle: "",
                                      dataReference: index == 0
                                          ? [0, 20, 40, 50, 70, 90, 100, 120]
                                          : [0, 20, 40, 50, 70, 90, 100],
                                      spaceBetweenTube: (index == 1) ? 35 : 68),
                                  const Gap(24),
                                ],
                              );
                            }),
                      ),
                    ],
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
                String titleReport = isIndexTestFirst
                    ? "${word.report} ${word.speed}"
                    : "${word.report} $title ";
                provider.getBalance(title.toLowerCase()).then((onValue) {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => PhysicReportScreen(
                                physicReport: provider.physicReport,
                                title: titleReport,
                                totalHcpLevel: const [
                                  'Négatif',
                                  '0Hcp',
                                  '5Hcp',
                                  '10Hcp',
                                  '15Hcp',
                                  '20Hcp',
                                  '25Hcp',
                                  '30Hcp',
                                  '36Hcp',
                                ],
                                isSpeed: isIndexTestFirst,
                              )));
                });
              },
              child: PracticeSectorGame(
                title: title,
                value: "$average%",
                color: textColor,
                indicatorColors: (average < 50)
                    ? ColorsPallete.red40
                    : (average < 75)
                        ? ColorsPallete.orange60
                        : ColorsPallete.green90,
                titleStyle: Theme.of(context).textTheme.displayLarge!.copyWith(
                    fontSize: 18, color: textColor, fontFamily: 'Red hat Display'),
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
