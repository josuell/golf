import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/collapsible_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_bottom_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:intl/intl.dart';

class CustomInlineCalendar extends StatefulWidget {
  final void Function(DateTime selectedDate) onSelectedDate;
  const CustomInlineCalendar({super.key, required this.onSelectedDate});

  @override
  State<CustomInlineCalendar> createState() => _CustomInlineCalendarState();
}

class _CustomInlineCalendarState extends State<CustomInlineCalendar> {
  DateTime selectedDate = DateTime.now();
  DateTime selectedMonth = DateTime.now();

  @override
  void initState() {
    super.initState();
  }

  int getDaysInMonth(int year, int month) {
    // Create a DateTime object for the first day of the next month
    DateTime firstDayNextMonth;

    if (month == 12) {
      // If the month is December, move to January of the next year
      firstDayNextMonth = DateTime(year + 1, 1, 1);
    } else {
      // Otherwise, move to the first day of the next month
      firstDayNextMonth = DateTime(year, month + 1, 1);
    }

    // Subtract one day from the first day of the next month to get the last day of the current month
    DateTime lastDayCurrentMonth =
        firstDayNextMonth.subtract(const Duration(days: 1));

    // Return the day of the last day of the current month, which gives the number of days in the month
    return lastDayCurrentMonth.day;
  }

  DateTime addMonth(DateTime date) {
    int newYear = date.year;
    int newMonth = date.month + 1;

    if (newMonth > 12) {
      newMonth = 1;
      newYear += 1;
    }

    // Handle the case where the resulting month does not have enough days
    int newDay = date.day;
    int daysInNewMonth = DateTime(newYear, newMonth + 1, 0).day;

    if (newDay > daysInNewMonth) {
      newDay = daysInNewMonth;
    }

    return DateTime(newYear, newMonth, newDay);
  }

  DateTime subtractMonth(DateTime date) {
    int newMonth = date.month - 1;
    int newYear = date.year;

    if (newMonth < 1) {
      newMonth = 12;
      newYear -= 1;
    }

    int newDay = date.day;
    int daysInNewMonth = DateTime(newYear, newMonth + 1, 0).day;

    if (newDay > daysInNewMonth) {
      newDay = daysInNewMonth;
    }

    return DateTime(newYear, newMonth, newDay);
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    final months = word.months.split(".").toList();
    final days = word.days.split(".").toList();
    return Container(
      padding: const EdgeInsets.only(
        right: 8,
        left: 8,
        top: 16,
      ),
      color: Colors.white,
      child: Column(
        children: [
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        selectedMonth = subtractMonth(selectedMonth);
                      });
                    },
                    icon: const Icon(
                      FontAwesomeIcons.chevronLeft,
                      size: 27,
                      color: ColorsPallete.blue80,
                    ),
                  ),
                  Text(
                    "${months[selectedMonth.month - 1]} ${selectedMonth.year}",
                    style: textTheme.titleSmall,
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        selectedMonth = addMonth(selectedMonth);
                      });
                    },
                    icon: const Icon(
                      FontAwesomeIcons.chevronRight,
                      size: 27,
                      color: ColorsPallete.blue80,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 16,
              ),
              SizedBox(
                height: 72,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount:
                      getDaysInMonth(selectedMonth.year, selectedMonth.month),
                  itemBuilder: (context, index) {
                    DateTime date = DateTime(
                        selectedMonth.year, selectedMonth.month, (index + 1));
                    final bool isSelected = (selectedDate.day == date.day &&
                        selectedDate.month == date.month &&
                        selectedDate.year == date.year);
                    final String day = days[date.weekday - 1].substring(0, 3);
                    if (isSelected) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 6,
                        ),
                        width: 42,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(15),
                            topLeft: Radius.circular(15),
                          ),
                          color: ColorsPallete.blue80,
                        ),
                        child: Column(
                          children: [
                            Text(
                              day,
                              style: textTheme.displayMedium!.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text(
                              "${index + 1}",
                              style: textTheme.displayMedium!.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          ],
                        ),
                      );
                    } else {
                      return TextButton(
                        onPressed: () {
                          setState(() {
                            selectedDate = date;
                          });
                          widget.onSelectedDate(selectedDate);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 6,
                          ),
                          width: 42,
                          child: Column(
                            children: [
                              Text(
                                day,
                                style: textTheme.displayMedium!.copyWith(
                                  color: ColorsPallete.grey60,
                                ),
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Text(
                                "${index + 1}",
                                style: textTheme.displayMedium!.copyWith(
                                  color: ColorsPallete.grey60,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    }
                  },
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
