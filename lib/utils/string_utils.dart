import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class StringUtils {
  static String gameSectorName(GameSector gameSector, AppLocalizations word) {
    switch (gameSector) {
      case GameSector.putting:
        return word.putting;
      case GameSector.autGreen:
        return word.autGreen;
      case GameSector.attGreen:
        return word.attGreen;
      case GameSector.faceoff:
        return word.faceOff;
      default:
        return word.putting;
    }
  }

  static String gameSectorText(GameSector gameSector, AppLocalizations word) {
    switch (gameSector) {
      case GameSector.putting:
        return word.putting;
      case GameSector.autGreen:
        return word.autGreenText;
      case GameSector.attGreen:
        return word.attGreenText;
      case GameSector.faceoff:
        return word.faceOff;
      default:
        return word.putting;
    }
  }
}
