import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_home_provider.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/constant/practice_constant_data.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/widget/practice_sector_game.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/tube_chart.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/home_header_page.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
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
      backgroundColor: ColorsPallete.blue80,
      appBar: AppBar(
        backgroundColor: ColorsPallete.blue80,
        toolbarHeight: 0,
        scrolledUnderElevation: 0,
      ),
      body: Consumer<TestingHomeProvider>(
        builder: (context, provider, _) {
          double? puttingValue;
          double? autGreenValue;
          double? attGreenValue;
          double? faceOffValue;
          if (!provider.isLoading && provider.practicePercentList.isNotEmpty) {
            puttingValue = provider.practicePercentList.where((element) => (element.gameSector == GameSector.putting)).first.value;
            autGreenValue = provider.practicePercentList.where((element) => (element.gameSector == GameSector.autGreen)).first.value;
            attGreenValue = provider.practicePercentList.where((element) => (element.gameSector == GameSector.attGreen)).first.value;
            faceOffValue = provider.practicePercentList.where((element) => (element.gameSector == GameSector.faceoff)).first.value;
          }
          return SafeArea(
            child: provider.isLoading
                ? const Center(child: Loader())
                : RefreshIndicator(
                    color: ColorsPallete.green50,
                    backgroundColor: Colors.white,
                    edgeOffset: 5,
                    displacement: 50,
                    onRefresh: () async {
                      provider.getTestingHomeData(context);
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
                                      AppIconAssets.practiceIcon,
                                      height: 73,
                                    ),
                                    percentValue: provider.practicePercentList,
                                    title: word.practice,
                                    value: provider.calculateAverageHCP(
                                      provider.practicePercentList.map((element) => element.value).toList(),
                                    ),
                                    index: "HCP",
                                  ),
                                  const Gap(16),
                                  CustomTextButton(
                                    text: word.startTest,
                                    onPressed: () {
                                      pushWithoutNavBar(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => const HomeTestPractice(),
                                        ),
                                      );
                                    },
                                  ),
                                  const Gap(16),
                                ],
                              ),
                            ),
                          ),
                          Container (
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
                                          value: puttingValue == null ? "-" : "${puttingValue.toStringAsFixed(1)} hcp",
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
                                          dataValues: provider.testingHome.practice
                                              .where((element) => (element.gameSector == GameSector.putting))
                                              .map((element) => element.statsValue)
                                              .first,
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
                                          value: autGreenValue == null ? "-" : "${autGreenValue.toStringAsFixed(1)} hcp",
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
                                          dataValues: provider.testingHome.practice
                                              .where((element) => (element.gameSector == GameSector.autGreen))
                                              .map((element) => element.statsValue)
                                              .first,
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
                                          value: attGreenValue == null ? "-" : "${attGreenValue.toStringAsFixed(1)} hcp",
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
                                          dataValues: provider.testingHome.practice
                                              .where((element) => (element.gameSector == GameSector.attGreen))
                                              .map((element) => element.statsValue)
                                              .first,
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
                                          value: faceOffValue == null ? "-" : "${faceOffValue.toStringAsFixed(1)} hcp",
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
                                          dataValues: provider.testingHome.practice
                                              .where((element) => (element.gameSector == GameSector.faceoff))
                                              .map((element) => element.statsValue)
                                              .first,
                                          topYAxis: "36",
                                          bottomYAxis: "-7",
                                          barremPosition: 5,
                                          tubeSpace: 70,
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
        },
      ),
    );
  }
}
