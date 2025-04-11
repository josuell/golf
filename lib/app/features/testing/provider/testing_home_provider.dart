import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/testing/service/home/testing_home_service.dart';
import 'package:inside_golf_mobile/app/models/testing/home/practice_stats_model.dart';
import 'package:inside_golf_mobile/app/models/testing/home/testing_home_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_report.dart';
import 'package:inside_golf_mobile/app/screen/testing/models/percent_testing_model.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/calcul_utils.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/string_utils.dart';

import '../../../models/testing/physic/physic_refact.dart';

class TestingHomeProvider with ChangeNotifier {
  bool isLoading = false;
  bool hasError = false;
  TestingHomeService service = TestingHomeService();
  List<PhysicRefact> resultPhysic = [];
  PhysicReport? physicReport;
  double avaragePhysic = 0.0;
  List<PercentTestingModel> practicePercentList = [];
  TestingHomeModel testingHome = TestingHomeModel(
    practice: [],
  );

  void resetErrorValue() {
    hasError = false;
    notifyListeners();
  }

  Future<void> getAverageTestingPhysic() async {
    changeLoading(true);
    double sum = 0.0;
    try {
      resultPhysic = await service.getPhysicTestingHomeData();
      for (var i = 0; i < resultPhysic.length; i++) {
        sum += resultPhysic[i].average;
      }
      avaragePhysic = sum / resultPhysic.length;
    } catch (e) {
      setErrorState(true);
      rethrow;
    } finally {
      changeLoading(false);
    }
  }

  Future<void> getBalance(String nameTest) async {
    try {
      changeLoading(true);
      physicReport = await service.getBalanceData(nameTest);
    } catch (e) {
      setErrorState(true);
      throw Exception(e);
    } finally {
      changeLoading(false);
    }
  }

  int getBarremPosition(int index) {
    int percentage = 0;
    if (practicePercentList.isNotEmpty && practicePercentList[index].value != null) {
      percentage = practicePercentList[index].value!.toInt();
    }
    return percentage;
  }

  void setErrorState(bool hasError) {
    this.hasError = hasError;
    notifyListeners();
  }

  changeLoading(bool onLoading) {
    isLoading = onLoading;
    notifyListeners();
  }

  void setPercentListData(BuildContext context, TestingHomeModel data) {
    practicePercentList.clear();
    for (var element in data.practice) {
      practicePercentList.add(_setPercentTestingModel(context, element));
    }
  }

  PercentTestingModel _setPercentTestingModel(BuildContext context, PracticeStatsModel practice) {
    late PercentTestingModel model;
    switch (practice.gameSector) {
      case GameSector.putting:
        model = PercentTestingModel(
          value: CalculUtils.calculateAverageHCP(
            practice.statsValue.map((value) => value.value).toList(),
          ),
          percent: CalculUtils.changeHCPtoPercent(
            CalculUtils.calculateAverageHCP(
              practice.statsValue.map((value) => value.value).toList(),
            ),
          ),
          label: StringUtils.gameSectorText(practice.gameSector, AppLocalizations.of(context)!),
          color: ColorsPallete.orange60,
          gameSector: practice.gameSector,
        );
        break;
      case GameSector.autGreen:
        model = PercentTestingModel(
          value: CalculUtils.calculateAverageHCP(
            practice.statsValue.map((value) => value.value).toList(),
          ),
          percent: CalculUtils.changeHCPtoPercent(
            CalculUtils.calculateAverageHCP(
              practice.statsValue.map((value) => value.value).toList(),
            ),
          ),
          label: StringUtils.gameSectorText(practice.gameSector, AppLocalizations.of(context)!),
          color: ColorsPallete.green50,
          gameSector: practice.gameSector,
        );
        break;
      case GameSector.attGreen:
        model = PercentTestingModel(
          value: CalculUtils.calculateAverageHCP(
            practice.statsValue.map((value) => value.value).toList(),
          ),
          percent: CalculUtils.changeHCPtoPercent(
            CalculUtils.calculateAverageHCP(
              practice.statsValue.map((value) => value.value).toList(),
            ),
          ),
          label: StringUtils.gameSectorText(practice.gameSector, AppLocalizations.of(context)!),
          color: ColorsPallete.purple60,
          gameSector: practice.gameSector,
        );
        break;
      case GameSector.faceoff:
        model = PercentTestingModel(
          value: CalculUtils.calculateAverageHCP(
            practice.statsValue.map((value) => value.value).toList(),
          ),
          percent: CalculUtils.changeHCPtoPercent(
            CalculUtils.calculateAverageHCP(
              practice.statsValue.map((value) => value.value).toList(),
            ),
          ),
          label: StringUtils.gameSectorText(practice.gameSector, AppLocalizations.of(context)!),
          color: ColorsPallete.blue30,
          gameSector: practice.gameSector,
        );
        break;
      default:
        return PercentTestingModel(
          value: CalculUtils.calculateAverageHCP(
            practice.statsValue.map((value) => value.value).toList(),
          ),
          percent: CalculUtils.changeHCPtoPercent(
            CalculUtils.calculateAverageHCP(
              practice.statsValue.map((value) => value.value).toList(),
            ),
          ),
          label: StringUtils.gameSectorText(practice.gameSector, AppLocalizations.of(context)!),
          color: ColorsPallete.orange60,
          gameSector: practice.gameSector,
        );
    }
    return model;
  }

  Future<void> getTestingHomeData(BuildContext context) async {
    try {
      changeLoading(true);
      testingHome = await service.getTestingHomeData();
      setPercentListData(context, testingHome);
    } catch (e) {
      setErrorState(true);
      throw Exception(e);
    } finally {
      changeLoading(false);
    }
  }
}
