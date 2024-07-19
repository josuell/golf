import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:intl/intl.dart';

class DateTimePicker extends StatefulWidget {
  final void Function(DateTime?) onDateTimeChanged;

  const DateTimePicker({
    super.key,
    required this.onDateTimeChanged,
  });

  @override
  State<DateTimePicker> createState() => _DateTimePickerState();
}

class _DateTimePickerState extends State<DateTimePicker> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  Future<void> datePickerHandler() async {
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
        // print("Selected time: ${selectedTime!.hour}:${selectedTime!.minute}");
      });
    }
  }

  Future<void> pickDateTime() async {
    await datePickerHandler();
    if (selectedDate != null) {
      await timePickerHandler();
      if (selectedTime != null) {
        final DateTime finalDateTime = DateTime(
          selectedDate!.year,
          selectedDate!.month,
          selectedDate!.day,
          selectedTime!.hour,
          selectedTime!.minute,
        );
        widget.onDateTimeChanged(finalDateTime);
        print("final date time: ${finalDateTime}");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Date et Heure",
            style: textTheme.displayMedium!.copyWith(
              fontWeight: FontWeight.bold,
              color: ColorsPallete.blue80,
            )),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: ColorsPallete.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: ColorsPallete.grey,
            ),
          ),
          child: ListTile(
            onTap: () => pickDateTime(),
            title: Text(
              selectedDate != null
                  ? "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year} ${selectedTime != null ? 'à ${selectedTime!.hour}:${selectedTime!.minute}' : ''}"
                  : "Choisir une date et une heure",
            ),
          ),
        ),
      ],
    );
  }
}