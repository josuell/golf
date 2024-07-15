import 'package:intl/intl.dart';

class FormatStringUtils {
  static Map<String, String> formatFullName(String? fullName) {
    List<String> nameParts = fullName!.split(" ");
    String lastName = nameParts.sublist(0, nameParts.length - 1).join(" ");
    String firstName = nameParts.last;

    return {'lastName': lastName, 'firstName': firstName};
  }

  static String parseVimeoUrlToID(String videoUrl) {
    if (videoUrl.isNotEmpty) {
      String path = videoUrl.split("/")[3];
      return path;
    }
    return "";
  }

  static Map<String, String> parseUrlToVimeoCredentials(String videoUrl) {
    if (videoUrl.isNotEmpty) {
      final splited = videoUrl.split("/").last.split("?").first;
      return {
        "id": FormatStringUtils.parseVimeoUrlToID(videoUrl),
        "hash": splited,
      };
    }
    return {};
  }

  static formatDuration(int totalSeconds) {
    var minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;

    final minutesFormat = minutes.toString().padLeft(2, '0');
    final secondsFormat = seconds.toString().padLeft(2, '0');
    return "$minutesFormat:$secondsFormat";
  }

  static String formatCurrencyToEuro(double amount) {
    final NumberFormat euroFormat = NumberFormat.currency(
      locale: 'fr_FR',
      symbol: '€',
    );
    return euroFormat.format(amount);
  }
}
