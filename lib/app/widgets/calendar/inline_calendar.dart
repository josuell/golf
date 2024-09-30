import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:intl/intl.dart'; // For date formatting

class InlineCalendar extends StatefulWidget {
  final DateTime initialDate;
  final void Function(DateTime selectedDate) onDateSelected;

  const InlineCalendar({
    Key? key,
    required this.initialDate,
    required this.onDateSelected,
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
    selectedDate = widget.initialDate;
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

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    final days = word.days.split(".").toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {});
                },
                icon: const Icon(
                  FontAwesomeIcons.chevronLeft,
                  size: 27,
                  color: ColorsPallete.blue80,
                ),
              ),
              Text(
                DateFormat('MMMM yyyy').format(selectedDate),
                style: textTheme.titleSmall,
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  FontAwesomeIcons.chevronRight,
                  size: 27,
                  color: ColorsPallete.blue80,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(7, (index) {
                return Text(
                  days[index].substring(0, 3),
                  style: textTheme.displaySmall!.copyWith(
                      color: ColorsPallete.grey60,
                      fontSize: 14,
                      fontWeight: FontWeight.bold),
                );
              }),
            ),
            SizedBox(
              height: 80,
              child: PageView.builder(
                controller: pageController,
                itemCount: weeks.length,
                itemBuilder: (context, index) {
                  return Row(
                    children: weeks[index].map((date) {
                      final isSelected =
                          _isSelected(date); // Check if the date is selected
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedDate = date;
                            });
                            widget.onDateSelected(selectedDate);
                          },
                          child: Container(
                            decoration: isSelected
                                ? const BoxDecoration(
                                    color: ColorsPallete
                                        .blue80, // Highlight the selected date
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      topRight: Radius.circular(10),
                                    ),
                                  )
                                : null,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Text(
                              textAlign: TextAlign.center,
                              DateFormat('d').format(date),
                              style: textTheme.displaySmall!.copyWith(
                                color: isSelected
                                    ? Colors.white
                                    : ColorsPallete
                                        .grey60, // Color text based on selection
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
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
