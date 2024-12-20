import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/testing/service/home/testing_home_service.dart';
import 'package:inside_golf_mobile/app/models/testing/home/practice_stats_model.dart';
import 'package:inside_golf_mobile/app/models/testing/home/testing_home_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_report.dart';
import 'package:inside_golf_mobile/app/screen/testing/models/percent_testing_model.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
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
  TestingHomeModel testingHome = TestingHomeModel(
    practice: [],
  );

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
      print('physicreport : ${physicReport!.distanceCarry}');
    } catch (e) {
      setErrorState(true);
      rethrow;
    } finally {
      changeLoading(false);
    }
  }

  List<PercentTestingModel> practicePercentList = [];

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

  double? calculateAverageHCP(List<double?> hcpList) {
    List totalList = hcpList.where((element) => element != null).toList();
    if (totalList.isNotEmpty) {
      double totalHCP =
          hcpList.where((element) => element != null).reduce((a, b) => a! + b!)!;
      double average = totalHCP / hcpList.where((element) => element != null).length;
      return average;
    }
    return null;
  }

  double? changeHCPtoPercent(double? hcp) {
    if (hcp != null) {
      const double negativeValue = -1.639;
      const double positiveValue = 88.527;
      double percent = (negativeValue * hcp) + positiveValue;
      return percent;
    }
    return null;
  }

  void setPercentListData(BuildContext context, TestingHomeModel data) {
    practicePercentList.clear();
    for (var element in data.practice) {
      practicePercentList.add(_setPercentTestingModel(context, element));
    }
  }

  PercentTestingModel _setPercentTestingModel(
      BuildContext context, PracticeStatsModel practice) {
    late PercentTestingModel model;
    switch (practice.gameSector) {
      case GameSector.putting:
        model = PercentTestingModel(
          value: calculateAverageHCP(
            practice.statsValue.map((value) => value.value).toList(),
          ),
          percent: changeHCPtoPercent(
            calculateAverageHCP(
              practice.statsValue.map((value) => value.value).toList(),
            ),
          ),
          label: StringUtils.gameSectorText(
              practice.gameSector, AppLocalizations.of(context)!),
          color: ColorsPallete.orange60,
          gameSector: practice.gameSector,
        );
        break;
      case GameSector.autGreen:
        model = PercentTestingModel(
          value: calculateAverageHCP(
            practice.statsValue.map((value) => value.value).toList(),
          ),
          percent: changeHCPtoPercent(
            calculateAverageHCP(
              practice.statsValue.map((value) => value.value).toList(),
            ),
          ),
          label: StringUtils.gameSectorText(
              practice.gameSector, AppLocalizations.of(context)!),
          color: ColorsPallete.green50,
          gameSector: practice.gameSector,
        );
        break;
      case GameSector.attGreen:
        model = PercentTestingModel(
          value: calculateAverageHCP(
            practice.statsValue.map((value) => value.value).toList(),
          ),
          percent: changeHCPtoPercent(
            calculateAverageHCP(
              practice.statsValue.map((value) => value.value).toList(),
            ),
          ),
          label: StringUtils.gameSectorText(
              practice.gameSector, AppLocalizations.of(context)!),
          color: ColorsPallete.purple60,
          gameSector: practice.gameSector,
        );
        break;
      case GameSector.faceoff:
        model = PercentTestingModel(
          value: calculateAverageHCP(
            practice.statsValue.map((value) => value.value).toList(),
          ),
          percent: changeHCPtoPercent(
            calculateAverageHCP(
              practice.statsValue.map((value) => value.value).toList(),
            ),
          ),
          label: StringUtils.gameSectorText(
              practice.gameSector, AppLocalizations.of(context)!),
          color: ColorsPallete.blue30,
          gameSector: practice.gameSector,
        );
        break;
      default:
        return PercentTestingModel(
          value: calculateAverageHCP(
            practice.statsValue.map((value) => value.value).toList(),
          ),
          percent: changeHCPtoPercent(
            calculateAverageHCP(
              practice.statsValue.map((value) => value.value).toList(),
            ),
          ),
          label: StringUtils.gameSectorText(
              practice.gameSector, AppLocalizations.of(context)!),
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
      print("testingHome $testingHome");
      setPercentListData(context, testingHome);
    } catch (e) {
      setErrorState(true);
      throw Exception(e);
    } finally {
      changeLoading(false);
    }
  }
}
