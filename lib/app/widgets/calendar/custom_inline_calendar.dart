import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class CustomInlineCalendar extends StatefulWidget {
  final DateTime selectedDate;
  final void Function(
          DateTime selectedDate, DateTime startWeek, DateTime endWeek)
      onSelectedDate;
  const CustomInlineCalendar(
      {super.key, required this.onSelectedDate, required this.selectedDate});

  @override
  State<CustomInlineCalendar> createState() => _CustomInlineCalendarState();
}

class _CustomInlineCalendarState extends State<CustomInlineCalendar> {
  late DateTime selectedDate;
  late DateTime selectedMonth;
  late PageController pageController;
  int defaultPageIndex = 0;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.selectedDate;
    selectedMonth = DateTime(selectedDate.year, selectedDate.month, 1);
    pageController = PageController();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      final (start, end) = weekCorners();

      widget.onSelectedDate(selectedDate, start, end);

      pageController.jumpToPage(defaultPageIndex);
    });
  }

  List<DateTime> getAllDatesBetween(DateTime startDate, DateTime endDate) {
    List<DateTime> dates = [];

    DateTime currentDate = startDate;
    while (currentDate.isBefore(endDate) ||
        currentDate.isAtSameMomentAs(endDate)) {
      dates.add(currentDate);
      currentDate = currentDate.add(const Duration(days: 1));
    }

    return dates;
  }

  DateTime getDayByIndex(DateTime month, int weekIndex) {
    DateTime date = month;
    while (date.weekday != weekIndex) {
      date = date.add(const Duration(days: 1));
    }
    return date;
  }

  List<List<DateTime>> divideMonthByWeek(DateTime month) {
    List<List<DateTime>> weeks = [];
    final lastDayOfMonth = DateTime(month.year, month.month + 1, 1)
        .subtract(const Duration(days: 1));
    final firstMonday = getDayByIndex(month, 1);
    final lastSunday = getDayByIndex(lastDayOfMonth, 7);

    final listDates = getAllDatesBetween(firstMonday, lastSunday);
    final maxWeek = listDates.length / 7;
    for (int i = 0; i < maxWeek; i++) {
      weeks.add(listDates.sublist(i * 7, (i * 7) + 7));
    }
    final differenceDays = DateTime.now().difference(firstMonday).inDays.abs();
    defaultPageIndex = differenceDays ~/ 7;
    return weeks;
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
    print("datetime in switch month: ${DateTime(newYear, newMonth, newDay)}");
    return DateTime(newYear, newMonth, newDay);
  }

  (DateTime start, DateTime end) weekCorners() {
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

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    final weeks = divideMonthByWeek(selectedMonth);
    dynamic months = word.months.split(".");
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
                        print("left");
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
                  child: PageView.builder(
                    controller: pageController,
                    itemCount: weeks.length,
                    itemBuilder: (context, index) {
                      final dates = weeks[index];
                      return LayoutBuilder(
                        builder: (context, constraints) {
                          final width = constraints.maxWidth / 7;
                          return Row(
                            children: List.generate(
                              dates.length,
                              (dateIndex) {
                                final date = dates[dateIndex];
                                final bool isSelected =
                                    (selectedDate.day == date.day &&
                                        selectedDate.month == date.month &&
                                        selectedDate.year == date.year);
                                final String day =
                                    days[date.weekday - 1].substring(0, 3);
                                if (isSelected) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 6,
                                    ),
                                    width: width,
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
                                          style:
                                              textTheme.displaySmall!.copyWith(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ),
                                        Text(
                                          "${date.day}",
                                          style:
                                              textTheme.displaySmall!.copyWith(
                                            color: Colors.white,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )
                                      ],
                                    ),
                                  );
                                } else {
                                  return SizedBox(
                                    width: width,
                                    child: TextButton(
                                      onPressed: () {
                                        setState(() {
                                          selectedDate = date;
                                          months =
                                              months[selectedDate.month - 1];
                                          print(
                                              "selected month : ${selectedDate.year} ${months[selectedDate.month - 1]}");
                                        });
                                        final (startWeek, endWeek) =
                                            weekCorners();
                                        widget.onSelectedDate(
                                            selectedDate, startWeek, endWeek);
                                      },
                                      child: Column(
                                        children: [
                                          SizedBox(
                                            width: double.maxFinite,
                                            child: Text(
                                              day,
                                              style: textTheme.displaySmall!
                                                  .copyWith(
                                                fontSize: 14,
                                                color: ColorsPallete.gray60,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 8,
                                          ),
                                          Text(
                                            "${date.day}",
                                            style: textTheme.displaySmall!
                                                .copyWith(
                                              fontSize: 20,
                                              color: ColorsPallete.gray60,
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
                          );
                        },
                      );
                    },
                  ))
            ],
          ),
        ],
      ),
    );
  }
}
