class DateTimeUtils {
  static (DateTime start, DateTime end) weekCorners() {
    DateTime selectedDate = DateTime.now();
    DateTime startWeek = selectedDate;
    DateTime endWeek = selectedDate;
    while (startWeek.weekday != 1) {
      startWeek = startWeek.subtract(const Duration(days: 1));
    }
    while (endWeek.weekday != 7) {
      endWeek = endWeek.add(const Duration(days: 1));
    }
    return (startWeek, endWeek);
  }

  static Duration formatIntToDuration(int totalSeconds) {
    var minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;

    return Duration(minutes: minutes, seconds: seconds);
  }

  static String formatSecondToHour(int totalSeconds) {
    var minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;

    final minutesFormat = minutes.toString().padLeft(2, '0');
    final secondsFormat = seconds.toString().padLeft(2, '0');
    return "${minutesFormat}h$secondsFormat";
  }

  static DateTime parseStringToDateTime(String dateTimeString) {
    DateTime parsedDateTime = DateTime.parse(dateTimeString);
    return parsedDateTime;
  }
}
