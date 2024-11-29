import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/models/testing/home/stats_value_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/constant/enum.dart';

class PracticeStatsModel {
  final GameSector gameSector;
  List<StatsValueModel> statsValue = [];

  PracticeStatsModel({
    required this.gameSector,
    required this.statsValue,
  });

  factory PracticeStatsModel.fromJson(Map<String, dynamic> json) {
    PracticeStatsModel model = PracticeStatsModel(
      gameSector: _setGameSector(json["gameSector"]),
      statsValue: (json["elements"] as List).map((e) => StatsValueModel.fromJson(e)).toList(),
    );
    model = _changePenteValue(model);
    return model;
  }

  static PracticeStatsModel _changePenteValue(PracticeStatsModel practice) {
    PracticeStatsModel model = practice;
    for (var element in practice.statsValue) {
      if (element.reference.toLowerCase().contains("pente")) {
        element.setValue = _calculatePenteAverage(practice.statsValue);
      }
    }
    return model;
  }

  static double? _calculatePenteAverage(List<StatsValueModel> stats) {
    List<double?> list = stats
        .where(
          (element) => ((element.situationType != null && element.situationType! == SituationType.pente)),
        )
        .map((element) => element.value!)
        .toList();

    if (list.isNotEmpty) {
      double totalHCP = list.where((element) => element != null).reduce((a, b) => a! + b!)!;
      double average = totalHCP / list.where((element) => element != null).length;
      return average;
    }
    return null;
  }

  static GameSector _setGameSector(int index) {
    switch (index) {
      case 1:
        return GameSector.putting;
      case 2:
        return GameSector.autGreen;
      case 3:
        return GameSector.attGreen;
      case 4:
        return GameSector.faceoff;
      default:
        return GameSector.putting;
    }
  }
}
