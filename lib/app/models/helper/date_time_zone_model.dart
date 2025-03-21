class DateTimeZoneModel {
  final DateTime? dateTime;
  final int? timezoneType;
  final String? timeZone;

  DateTimeZoneModel({
    this.dateTime,
    this.timezoneType,
    this.timeZone,
  });

  factory DateTimeZoneModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return DateTimeZoneModel(
        dateTime: DateTime.now(),
        timezoneType: 3,
        timeZone: "UTC",
      );
    }
    return DateTimeZoneModel(
      dateTime: _parseStringToDateTime(json["date"]),
      timezoneType: json["timezone_type"],
      timeZone: json["timezone"],
    );
  }


  Map<String, dynamic> toJson() {
    return {
      "dateTime": dateTime?.toIso8601String(),
      "timezoneType": timezoneType,
      "timeZone": timeZone,
    };
  }

  static DateTime _parseStringToDateTime(String dateTimeString) {
    DateTime dateTime = DateTime.tryParse(dateTimeString)!;
    return dateTime;
  }
}
