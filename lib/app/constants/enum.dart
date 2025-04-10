import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

enum PlanTrainingType { practice, parcours, physics, other }

extension PlanTrainingTypeExtenstion on PlanTrainingType {
  int get trainingIndex {
    switch (this) {
      case PlanTrainingType.practice:
        return 1;
      case PlanTrainingType.parcours:
        return 2;
      case PlanTrainingType.physics:
        return 3;
      case PlanTrainingType.other:
        return 4;
      default:
        return 1;
    }
  }

  Widget get trainingIcon {
    switch (this) {
      case PlanTrainingType.practice:
        return SvgPicture.asset(
          height: 30,
          AppIconAssets.practiceIcon,
          fit: BoxFit.cover,
        );
      case PlanTrainingType.parcours:
        return SvgPicture.asset(
          height: 30,
          AppIconAssets.parcourIcon,
          fit: BoxFit.cover,
        );

      case PlanTrainingType.physics:
        return SvgPicture.asset(
          height: 30,
          AppIconAssets.physicIcon,
          fit: BoxFit.cover,
        );
      case PlanTrainingType.other:
        return Image.asset(
          height: 30,
          AppIconAssets.others,
          fit: BoxFit.contain,
        );
      default:
        return SvgPicture.asset(
          height: 30,
          AppIconAssets.practiceIcon,
          fit: BoxFit.cover,
        );
    }
  }
}

// Putting, Aut du Green, Attaque du Green, Mise en jeu
enum GameSector { putting, autGreen, attGreen, faceoff }

extension GameSectorExtenstion on GameSector {
  int get gameSectorIndex {
    switch (this) {
      case GameSector.putting:
        return 1;
      case GameSector.autGreen:
        return 2;
      case GameSector.attGreen:
        return 3;
      case GameSector.faceoff:
        return 4;
      default:
        return 1;
    }
  }
}

enum ProgressionNoteType { position, movement, exerciseAndDrill }

extension ProgressionNoteTypeExtension on ProgressionNoteType {
  int get noteTypeIndex {
    switch (this) {
      case ProgressionNoteType.position:
        return 1;
      case ProgressionNoteType.movement:
        return 2;
      case ProgressionNoteType.exerciseAndDrill:
        return 3;
      default:
        return 1;
    }
  }
}

enum TrainingSuccessfulStatus { success, failed, uncompleted }

extension TrainingSuccessfulStatusExtension on TrainingSuccessfulStatus {
  Color get statusColor {
    switch (this) {
      case TrainingSuccessfulStatus.success:
        return ColorsPallete.green60;
      case TrainingSuccessfulStatus.failed:
        return ColorsPallete.red70;
      case TrainingSuccessfulStatus.uncompleted:
        return ColorsPallete.gray50;
      default:
        return ColorsPallete.gray50;
    }
  }

  IconData get statusIcon {
    switch (this) {
      case TrainingSuccessfulStatus.success:
        return FontAwesomeIcons.circleCheck;
      case TrainingSuccessfulStatus.failed:
        return FontAwesomeIcons.circleXmark;
      case TrainingSuccessfulStatus.uncompleted:
        return FontAwesomeIcons.circleInfo;
      default:
        return FontAwesomeIcons.circleInfo;
    }
  }
}

enum TrainingType {
  pro,
  free,
  trainingFaute,
  speedTraining,
  morphotype,
  program,
  customSection,
  top10,
  thematic,
  other,
}

extension TrainingTypeExtension on TrainingType {
  String get trainingTypeKey {
    switch (this) {
      case TrainingType.pro:
        return "PRO";
      case TrainingType.free:
        return "FREE";
      case TrainingType.customSection:
        return "CUSTOM_SECTION";
      case TrainingType.top10:
        return "TOP10";
      case TrainingType.trainingFaute:
        return "TRAINING_FAUTE";
      case TrainingType.morphotype:
        return "MORPHOTYPE";
      case TrainingType.speedTraining:
        return "SPEED_TRAINING";
      case TrainingType.program:
        return "PROGRAM";
      case TrainingType.other:
        return "OTHER";
      case TrainingType.thematic:
        return "THEMATIC";
      default:
        return "OTHER";
    }
  }
}
