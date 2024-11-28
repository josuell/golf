import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/models/testing/home/stats_value_model.dart';

class PracticeStatsModel {
  final GameSector gameSector;
  List<StatsValueModel> statsValue = [];

  PracticeStatsModel({
    required this.gameSector,
    required this.statsValue,
  });

  factory PracticeStatsModel.fromJson(Map<String, dynamic> json) {
    return PracticeStatsModel(
      gameSector: _setGameSector(json["gameSector"]),
      statsValue: (json["elements"] as List).map((e) => StatsValueModel.fromJson(e)).toList(),
    );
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
