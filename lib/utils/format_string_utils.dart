import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';

class FormatStringUtils {
  static Map<String, String> formatFullName(String? fullName) {
    List<String> nameParts = fullName!.split(" ");
    String lastName = nameParts.sublist(0, nameParts.length - 1).join(" ");
    String firstName = nameParts.last;

    return {'lastName': lastName, 'firstName': firstName};
  }

  static Map<String, String> parseUrlToVimeoCredentials(String videoUrl) {
    if (videoUrl.isNotEmpty) {
      final splited = videoUrl.split("/").last.split("?").first;
      return {
        "id": videoUrl,
        "hash": splited,
      };
    }
    return {};
  }

  static String formatDuration(int totalSeconds) {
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

  static String toPascalCase(String input) {
    return input.split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }

  static String formatDateTimeToLong(DateTime dateTime, Locale local) {
    final DateFormat dateFormatter = DateFormat(
      'EEEE dd MMMM',
      local.languageCode,
    );
    String dateFormatterString = dateFormatter.format(dateTime);
    final String timeFormatter = formatTime(dateTime);
    final String formatter = "$dateFormatterString - $timeFormatter";
    return toPascalCase(formatter);
  }

  static String formatDateToLong(DateTime dateTime, Locale local) {
    final DateFormat dateFormatter = DateFormat(
      'EEEE dd MMMM',
      local.languageCode,
    );
    String dateFormatterString = dateFormatter.format(dateTime);
    return toPascalCase(dateFormatterString);
  }

  static String formatDateToLongWithoutDay(DateTime dateTime, Locale local) {
    final DateFormat dateFormatter = DateFormat(
      'dd MMMM yyyy',
      local.languageCode,
    );
    String dateFormatterString = dateFormatter.format(dateTime);
    return toPascalCase(dateFormatterString);
  }

  static String formatTime(DateTime dateTime) {
    final DateFormat formatter = DateFormat('H:m');
    String formattedString = formatter.format(dateTime);

    List<String> parts = formattedString.split(':');
    if (parts[1] == '0') {
      return '${parts[0]}h';
    } else {
      return '${parts[0]}h${parts[1]}';
    }
  }

  static String favoriteDateTimeFormat(DateTime dateTime, Locale local) {
    final DateFormat dateFormatter = DateFormat(
      'dd MMMM',
      local.languageCode,
    );
    String dateFormatterString = dateFormatter.format(dateTime);
    final String timeFormatter = formatTime(dateTime);
    final String formatter = "$dateFormatterString, $timeFormatter";
    return formatter;
  }

  static String formattedDateString(String dateString) {
    DateTime date = DateTime.parse(dateString);
    var outputFormat = DateFormat("dd/MM/yyyy");
    var outputDate = outputFormat.format(date);

    return outputDate;
  }

  static getCountryName(String countryCode) {
    try {
      var country = CountryCode.fromCountryCode(countryCode);
      return country.name ?? "";
    } catch (error) {
      return "";
    }
  }

  static String formatPhoneNumber(String phoneNumber) {
    PhoneNumber regionCode = PhoneNumber.parse(phoneNumber);
    String format = regionCode.formatNsn();
    return "+${regionCode.countryCode} $format";
  }

  static PhoneNumber parseStringToPhoneNumber(String phoneNumber) {
    PhoneNumber regionCode = PhoneNumber.parse(phoneNumber);
    return regionCode;
  }
}
