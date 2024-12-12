import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/testing/service/home/testing_home_service.dart';
import 'package:inside_golf_mobile/app/models/testing/home/practice_stats_model.dart';
import 'package:inside_golf_mobile/app/models/testing/home/testing_home_model.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/report_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/models/percent_testing_model.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/string_utils.dart';

import '../../../models/testing/home/stats_value_model.dart';
import '../../../models/testing/physic/physic_refact.dart';

class TestingHomeProvider with ChangeNotifier {
  bool isLoading = false;
  bool hasError = false;
  TestingHomeService service = TestingHomeService();
  TestingHomeModel testingHome = TestingHomeModel(
    practice: [],
  );

  Future<List<PhysicRefact>?> getAverageTestingPhysic() async {
    try{
      var result = await service.getPhysicTestingHomeData();
      result.entries.map((entry) {
        String typeTestName = entry.key;
        ReportModel values = entry.value;
        double average = values.average;
        List<StatsValueModel> statsValues = (values.data).map((item) {
          return StatsValueModel(
            reference: item.testName,
            situationType: null,
            value: item.value,
            index: null,
          );
        }).toList();

        return PhysicRefact(
          typeTestName: typeTestName,
          average: average,
          data: statsValues,
        );
      }).toList();
      return null;
    }
    catch(e){
      rethrow;
    }
  }

  List<PercentTestingModel> practicePercentList = [];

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
      double totalHCP = hcpList.where((element) => element != null).reduce((a, b) => a! + b!)!;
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

  PercentTestingModel _setPercentTestingModel(BuildContext context, PracticeStatsModel practice) {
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
          label: StringUtils.gameSectorText(practice.gameSector, AppLocalizations.of(context)!),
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
          label: StringUtils.gameSectorText(practice.gameSector, AppLocalizations.of(context)!),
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
          label: StringUtils.gameSectorText(practice.gameSector, AppLocalizations.of(context)!),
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
          label: StringUtils.gameSectorText(practice.gameSector, AppLocalizations.of(context)!),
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
