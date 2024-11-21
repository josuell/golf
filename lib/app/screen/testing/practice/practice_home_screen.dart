import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/screen/testing/models/percent_testing_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/constant/practice_constant_data.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/widget/practice_sector_game.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/tube_chart.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/home_header_page.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import 'constant/test_data.dart';
import 'home_test_practice.dart';

class PracticeHomeScreen extends StatefulWidget {
  const PracticeHomeScreen({super.key});

  @override
  State<PracticeHomeScreen> createState() => _PracticeHomeScreenState();
}

class _PracticeHomeScreenState extends State<PracticeHomeScreen> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;

    List<PercentTestingModel> indexList = [
      PercentTestingModel(value: 5, label: word.putting, color: ColorsPallete.orange60),
      PercentTestingModel(value: 6, label: word.autGreenText, color: ColorsPallete.green50),
      PercentTestingModel(value: 10, label: word.attGreenText, color: ColorsPallete.purple60),
      PercentTestingModel(value: 25, label: word.faceOff, color: ColorsPallete.blue30),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorsPallete.blue80,
        toolbarHeight: 0,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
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
                          AppIconAssets.practiceIcon,
                          height: 73,
                        ),
                        percentValue: indexList,
                        title: word.practice,
                        value: 9.5,
                        index: "HCP",
                      ),
                      Visibility(
                        visible: indexList.length > 4,
                        child: const Gap(16),
                      ),
                      CustomTextButton(
                        text: word.startTest,
                        onPressed: () {
                          pushWithoutNavBar(
                            context,
                            MaterialPageRoute(
                              builder: (_) => HomeTestPractice(
                                testType: TestData.testing,
                              ),
                            ),
                          );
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
                child: Column(
                  children: [
                    const SizedBox(
                      height: 16,
                    ),
                    SizedBox(
                      height: 300,
                      width: MediaQuery.of(context).size.width,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: PracticeSectorGame(
                              title: word.putting,
                              value: "5 hcp",
                              color: ColorsPallete.orange60,
                              image: Image.asset(
                                AppImageAssets.putter1,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Flexible(
                            flex: 4,
                            child: TubeChart(
                              containerHeight: 300,
                              dataValues: PracticeConstantData.dataValues,
                              topYAxis: "36",
                              bottomYAxis: "-7",
                              barremPosition: 5,
                              refenceValues: PracticeConstantData.referenceValues,
                              primaryColor: ColorsPallete.orange60,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 300,
                      width: MediaQuery.of(context).size.width,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: PracticeSectorGame(
                              title: word.autGreenText,
                              value: "5 hcp",
                              color: ColorsPallete.green60,
                              image: Image.asset(
                                AppImageAssets.putter2,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Flexible(
                            flex: 4,
                            child: TubeChart(
                              containerHeight: 300,
                              dataValues: PracticeConstantData.dataValues,
                              topYAxis: "36",
                              bottomYAxis: "-7",
                              barremPosition: 5,
                              refenceValues: PracticeConstantData.referenceValues,
                              primaryColor: ColorsPallete.green60,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 300,
                      width: MediaQuery.of(context).size.width,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: PracticeSectorGame(
                              title: word.attGreenText,
                              value: "5 hcp",
                              color: ColorsPallete.purple60,
                              image: Image.asset(
                                AppImageAssets.putter3,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Flexible(
                            flex: 4,
                            child: TubeChart(
                              containerHeight: 300,
                              dataValues: PracticeConstantData.dataValues,
                              topYAxis: "36",
                              bottomYAxis: "-7",
                              barremPosition: 5,
                              refenceValues: PracticeConstantData.referenceValues,
                              primaryColor: ColorsPallete.purple60,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 300,
                      width: MediaQuery.of(context).size.width,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: PracticeSectorGame(
                              title: word.faceOff,
                              value: "5 hcp",
                              color: ColorsPallete.blue30,
                              image: Image.asset(
                                AppImageAssets.putter4,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Flexible(
                            flex: 4,
                            child: TubeChart(
                              containerHeight: 300,
                              dataValues: PracticeConstantData.dataValues,
                              topYAxis: "36",
                              bottomYAxis: "-7",
                              barremPosition: 5,
                              refenceValues: PracticeConstantData.referenceValues,
                              primaryColor: ColorsPallete.blue30,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 100,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
