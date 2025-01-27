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
    int hours = totalSeconds ~/ 3600;
    int minutes = (totalSeconds % 3600) ~/ 60;

    final hourFormat = hours.toString().padLeft(2, '0');
    final minuteFormat = minutes.toString().padLeft(2, '0');
    return "${hourFormat}h$minuteFormat";
  }

  static DateTime parseStringToDateTime(String dateTimeString) {
    DateTime parsedDateTime = DateTime.parse(dateTimeString);
    return parsedDateTime;
  }
}
