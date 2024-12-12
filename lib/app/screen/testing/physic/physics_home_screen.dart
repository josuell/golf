import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/physic_testing_provider.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_home_provider.dart';
import 'package:inside_golf_mobile/app/models/testing/home/stats_value_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_refact.dart';
import 'package:inside_golf_mobile/app/screen/testing/models/percent_testing_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/start_physic_testing.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/widget/practice_sector_game.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/home_header_page.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_image_assets.dart';
import '../widget/tube_chart.dart';

class PhysicsHomeScreen extends StatefulWidget {
  const PhysicsHomeScreen({super.key});

  @override
  State<PhysicsHomeScreen> createState() => _PhysicsHomeScreenState();
}

class _PhysicsHomeScreenState extends State<PhysicsHomeScreen> {
  List<PhysicRefact>? result;


  @override
  void initState(){
    super.initState();
    var provider = Provider.of<TestingHomeProvider>(context, listen: false);
    provider.getAverageTestingPhysic().then((onValue)=>result = onValue);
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
                                percentValue: [
                                  PercentTestingModel(value: 82, label: word.speed),
                                  PercentTestingModel(value: 60, label: word.stability),
                                  PercentTestingModel(value: 30, label: word.power),
                                  PercentTestingModel(value: 25, label: word.coordination),
                                  PercentTestingModel(value: 18, label: word.flexibility),
                                ],
                                title: word.physical,
                                value: 57.6,
                                index: "%",
                              ),
                              const Gap(16),
                              CustomTextButton(
                                text: word.startTest,
                                onPressed: () {
                                  var provider = Provider.of<PhysicTestingProvider>(context, listen: false);
                                  provider.getSkillList().then((onValue)=> pushScreen(context, screen: StartPhysicTesting(test :provider.tests)));

                                },
                              ),
                              const Gap(16),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        // height: MediaQuery.of(context).size.height,
                        color: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            statScreen(
                                title:word.speed,
                                average:20,
                                textColor:ColorsPallete.blue70,
                                topChartTitle:"Hcp",
                               nameImage: AppImageAssets.putter1,
                                dataStat:[
                                  StatsValueModel(reference: "Vit.actuel", value: 12, index: 'miles'),
                                  StatsValueModel(reference: "Vit.moy de ma catégorie", value: 4, index: 'mph'),
                                  StatsValueModel(reference: "Vit.meilleur de ma catégorie", value: 20, index: 'mph'),
                                ],
                            barem: 10,
                            bottomChartTitle: "",
                            dataReference: [0, 5, 10, 20, 25, 30, 36],
                              spaceBetweenTube: 64
                            ),
                            const Gap(24),
                            statScreen(
                                title:word.stability,
                                average:20,
                                textColor:ColorsPallete.blue70,
                                topChartTitle:"",
                               nameImage: AppImageAssets.putter1,
                                dataStat:[
                                  StatsValueModel(reference: "Yeux fermés", value: 100, index: '%'),
                                  StatsValueModel(reference: "1 Pieds", value: 50, index: '%'),
                                  StatsValueModel(reference: "1 pieds yeux fermés", value: 20, index: '%'),
                                ],
                            barem: 50,
                            bottomChartTitle: "",
                            dataReference: [0, 20,40,50,70,90,100],
                              spaceBetweenTube: 24.08
                            ),
                            const Gap(24),
                            statScreen(
                                title:word.power,
                                average:20,
                                textColor:ColorsPallete.blue70,
                                topChartTitle:"",
                               nameImage: AppImageAssets.putter1,
                                dataStat:[
                                  StatsValueModel(reference: "Saut Horizontal", value: 100, index: '%'),
                                  StatsValueModel(reference: "Saut Vertical", value: 40, index: '%'),
                                  StatsValueModel(reference: "Lancer Medecine Ball", value: 70, index: '%'),
                                ],
                            barem: 50,
                            bottomChartTitle: "",
                            dataReference: [0, 20,40,50,70,90,100],
                              spaceBetweenTube: 70.73
                            ),
                            const Gap(24),
                            statScreen(
                                title:word.coordination,
                                average:74,
                                textColor:ColorsPallete.blue70,
                                topChartTitle:"",
                               nameImage: AppImageAssets.putter1,
                                dataStat:[
                                  StatsValueModel(reference: "Test 1", value: 100, index: '%'),
                                  StatsValueModel(reference: "Test 2", value: 40, index: '%'),
                                  StatsValueModel(reference: "Test 3", value: 40, index: '%'),
                                ],
                            barem: 50,
                            bottomChartTitle: "",
                            dataReference: [0, 20,40,50,70,90,100],
                              spaceBetweenTube: 70.73
                            ),
                            const Gap(24),
                            statScreen(
                                title:word.flexibility,
                                average:80,
                                textColor:ColorsPallete.blue70,
                                topChartTitle:"",
                               nameImage: AppImageAssets.putter1,
                                dataStat:[
                                  StatsValueModel(reference: "Test 1", value: 100, index: '%'),
                                  StatsValueModel(reference: "Test 2", value: 40, index: '%'),
                                  StatsValueModel(reference: "Test 3", value: 40, index: '%'),
                                ],
                            barem: 50,
                            bottomChartTitle: "",
                            dataReference: [0, 20,40,50,70,90,100],
                              spaceBetweenTube: 24
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
        );
      }),
    );
  }

  Widget statScreen(
      {required String title,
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
            child: PracticeSectorGame(
              title: title,
              value: "$average%",
              color: textColor,
              indicatorColors: (average<50)?ColorsPallete.red40:(average<75)?ColorsPallete.orange60:ColorsPallete.green90,
              titleStyle: Theme.of(context).textTheme.displayLarge!.copyWith(fontSize: 18, color: textColor),
              image: Image.asset(
                nameImage,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Flexible(
            flex: 4,
            child: TubeChart(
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
