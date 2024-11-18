import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/screen/testing/models/percent_testing_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/constant/practice_constant_data.dart';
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
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 90),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    HomeHeaderPage(
                      thumbnail: SvgPicture.asset(
                        AppIconAssets.practiceIcon,
                        height: 73,
                      ),
                      percentValue: [
                        PercentTestingModel(value: 5, label: word.putting, color: ColorsPallete.orange60),
                        PercentTestingModel(value: 6, label: word.autGreenText, color: ColorsPallete.green50),
                        PercentTestingModel(value: 10, label: word.attGreenText, color: ColorsPallete.purple60),
                        PercentTestingModel(value: 25, label: word.faceOff, color: ColorsPallete.blue30),
                      ],
                      title: word.practice,
                      value: 9.5,
                      index: "HCP",
                    ),
                    const Gap(15),
                    CustomTextButton(
                      text: word.startTest,
                      onPressed: () {
                        pushWithoutNavBar(context, MaterialPageRoute(builder: (_)=>HomeTestPractice(testType: TestData.testing,),),);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 30,
                    ),
                    SizedBox(
                      height: 600,
                      width: MediaQuery.of(context).size.width,
                      child: TubeChart(
                        containerHeight: 600,
                        dataValues: PracticeConstantData.dataValues,
                        maxYAxisValue: 36,
                        minYAxisValue: -7,
                        refenceValues: PracticeConstantData.referenceValues,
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
