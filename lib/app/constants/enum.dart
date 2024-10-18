import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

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

  Widget get trainingIcon {
    switch (this) {
      case TrainingType.practice:
        return SvgPicture.asset(
          height: 30,
          AppIconAssets.practiceIcon,
          fit: BoxFit.cover,
        );
      case TrainingType.parcours:
        return SvgPicture.asset(
          height: 30,
          AppIconAssets.parcourIcon,
          fit: BoxFit.cover,
        );

      case TrainingType.physics:
        return SvgPicture.asset(
          height: 30,
          AppIconAssets.physicIcon,
          fit: BoxFit.cover,
        );
      case TrainingType.other:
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
