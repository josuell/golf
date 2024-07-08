import 'dart:math';

import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class DateTimePicker extends StatefulWidget {
  final void Function(DateTime?) onDateChanged;
  final void Function(TimeOfDay?) onTimeChanged;

  const DateTimePicker(
      {super.key, required this.onDateChanged, required this.onTimeChanged});

  @override
  State<DateTimePicker> createState() => _DateTimePickerState();
}

class _DateTimePickerState extends State<DateTimePicker> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    DateTime? selectedDate;
    TimeOfDay? selectedTime;

    datePickerHandler() async {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate ?? DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(2101),
      );
      if (picked != null) {
        setState(() {
          selectedDate = picked;
        });
        widget.onDateChanged(picked);
      }
    }

    Future<void> timePickerHandler() async {
      final TimeOfDay? picked = await showTimePicker(
        context: context,
        initialTime: selectedTime ?? TimeOfDay.now(),
      );
      if (picked != null) {
        setState(() {
          selectedTime = picked;
        });
        widget.onTimeChanged(picked);
      }
    }

    Container reusableContainer(
        {required Widget child,
        EdgeInsetsGeometry padding =
            const EdgeInsets.symmetric(horizontal: 16)}) {
      return Container(
        padding: padding,
        decoration: BoxDecoration(
          color: ColorsPallete.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: ColorsPallete.grey,
          ),
        ),
        child: child,
      );
    }

    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Jour",
                style: textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ColorsPallete.blue80,
                )),
            reusableContainer(
                child: ListTile(
                    onTap: () => datePickerHandler(),
                    title: Text("Choisir une date"))),
          ],
        ),
        const SizedBox(height: 24),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Heure",
                style: textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ColorsPallete.blue80,
                )),
            reusableContainer(
                child: ListTile(
                    onTap: () => timePickerHandler(),
                    title: Text("Choisir une heure"))),
          ],
        )
      ],
    );
  }
}
