import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:intl/intl.dart';

class InlineCalendar extends StatefulWidget {
  final DateTime selectedDate;
  final void Function(
          DateTime selectedDate, DateTime startWeek, DateTime endWeek)
      onSelectedDate;

  const InlineCalendar({
    Key? key,
    required this.selectedDate,
    required this.onSelectedDate,
  }) : super(key: key);

  @override
  _InlineCalendarState createState() => _InlineCalendarState();
}

class _InlineCalendarState extends State<InlineCalendar> {
  late DateTime selectedDate;
  late PageController pageController;
  late List<List<DateTime>> weeks;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.selectedDate;
    weeks = _generateWeeksInMonth(selectedDate);
    pageController = PageController(initialPage: _getInitialWeekIndex());
  }

  // Generate weeks based on the month of the selected date
  List<List<DateTime>> _generateWeeksInMonth(DateTime date) {
    List<List<DateTime>> weeks = [];
    DateTime firstDayOfMonth = DateTime(date.year, date.month, 1);
    DateTime lastDayOfMonth = DateTime(date.year, date.month + 1, 0);

    DateTime startDate =
        firstDayOfMonth.subtract(Duration(days: firstDayOfMonth.weekday - 1));
    DateTime endDate =
        lastDayOfMonth.add(Duration(days: 7 - lastDayOfMonth.weekday));

    while (startDate.isBefore(endDate)) {
      List<DateTime> week = [];
      for (int i = 0; i < 7; i++) {
        week.add(startDate);
        startDate = startDate.add(const Duration(days: 1));
      }
      weeks.add(week);
    }
    return weeks;
  }

  // Determine the initial week index to jump to
  int _getInitialWeekIndex() {
    DateTime firstDayOfMonth =
        DateTime(selectedDate.year, selectedDate.month, 1);
    return DateTime.now().difference(firstDayOfMonth).inDays ~/ 7;
  }

  // Check if a date is selected
  bool _isSelected(DateTime date) {
    return selectedDate.year == date.year &&
        selectedDate.month == date.month &&
        selectedDate.day == date.day;
  }

  void setWeek() {
    var (startWeek, endWeek) = weekCorners();
    widget.onSelectedDate(selectedDate, startWeek, endWeek);
  }

  void _goToNextMonth() {
    setState(() {
      selectedDate = DateTime(selectedDate.year, selectedDate.month + 1, 1);
      weeks = _generateWeeksInMonth(selectedDate);
      pageController.jumpToPage(0); // Go to the first week of the new month
    });
    setWeek();
  }

  void _goToPreviousMonth() {
    setState(() {
      selectedDate = DateTime(selectedDate.year, selectedDate.month - 1, 1);
      weeks = _generateWeeksInMonth(selectedDate);
      pageController.jumpToPage(0); // Go to the first week of the new month
    });
    setWeek();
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
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    final days = word.days.split(".").toList();
    final months = word.months.split('.');

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: _goToPreviousMonth,
              icon: const Icon(
                FontAwesomeIcons.chevronLeft,
                size: 27,
                color: ColorsPallete.blue80,
              ),
            ),
            Text(
              "${months[selectedDate.month - 1]} ${selectedDate.year}",
              style: textTheme.titleMedium,
            ),
            IconButton(
              onPressed: _goToNextMonth,
              icon: const Icon(
                FontAwesomeIcons.chevronRight,
                size: 27,
                color: ColorsPallete.blue80,
              ),
            ),
          ],
        ),
        // const SizedBox(height: 8),
        Column(
          children: [
            SizedBox(
              height: 70,
              child: PageView.builder(
                controller: pageController,
                itemCount: weeks.length,
                itemBuilder: (context, index) {
                  return Row(
                    children: List.generate(7, (dayIndex) {
                      DateTime date = weeks[index][dayIndex];
                      final isSelected = _isSelected(date);
                  
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedDate = date;
                            });
                            setWeek();
                          },
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            child: Column(
                              children: [
                                Expanded(
                                  child: Container(
                                    decoration: isSelected
                                        ? const BoxDecoration(
                                            color: ColorsPallete.blue80,
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(10),
                                              topRight: Radius.circular(10),
                                            ),
                                          )
                                        : null,
                                    padding: const EdgeInsets.only(
                                        top: 6.3,
                                        bottom: 6.0,
                                        left: 10.0,
                                        right: 10.0),
                                    child: Column(
                                      children: [
                                        Text(
                                          days[dayIndex].substring(0, 3),
                                          style: textTheme.bodyMedium!.copyWith(
                                            color: isSelected
                                                ? Colors.white
                                                : ColorsPallete.grey60,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ),
                                        Text(
                                          DateFormat('d').format(date),
                                          style: textTheme.bodyMedium!.copyWith(
                                            color: isSelected
                                                ? Colors.white
                                                : ColorsPallete.grey60,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
