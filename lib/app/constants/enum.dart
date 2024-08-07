import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';

enum TrainingType { practice, parcours, physics, other }

extension TrainingTypeExtenstion on TrainingType {
  int get trainingIndex {
    switch (this) {
      case TrainingType.practice:
        return 1;
      case TrainingType.parcours:
        return 2;
      case TrainingType.physics:
        return 3;
      case TrainingType.other:
        return 4;
      default:
        return 1;
    }
  }

  String get trainingIcon {
    switch (this) {
      case TrainingType.practice:
        return AppIconAssets.practiceIcon;
      case TrainingType.parcours:
        return AppIconAssets.parcourIcon;
      case TrainingType.physics:
        return AppIconAssets.physicIcon;
      case TrainingType.other:
        return AppIconAssets.othersIcon;
      default:
        return AppIconAssets.practiceIcon;
    }
  }
}
