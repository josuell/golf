import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class DateTimePicker extends StatefulWidget {
  final void Function(DateTime?) onDateTimeChanged;
  final DateTime? selectedDateTime;

  const DateTimePicker({
    super.key,
    required this.onDateTimeChanged,
    required this.selectedDateTime,
  });

  @override
  State<DateTimePicker> createState() => _DateTimePickerState();
}

class _DateTimePickerState extends State<DateTimePicker> {
  DateTime? selectedDateTime;

  @override
  void initState() {
    super.initState();
    selectedDateTime = widget.selectedDateTime;
  }

  Future<void> datePickerHandler() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDateTime ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );

    if (picked != null) {
      setState(() {
        selectedDateTime = DateTime(
          picked.year,
          picked.month,
          picked.day,
          selectedDateTime?.hour ?? 0,
          selectedDateTime?.minute ?? 0,
        );
      });
    }
  }

  Future<void> timePickerHandler() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedDateTime != null
          ? TimeOfDay(
              hour: selectedDateTime!.hour, minute: selectedDateTime!.minute)
          : TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        selectedDateTime = DateTime(
          selectedDateTime?.year ?? DateTime.now().year,
          selectedDateTime?.month ?? DateTime.now().month,
          selectedDateTime?.day ?? DateTime.now().day,
          picked.hour,
          picked.minute,
        );
      });
    }
  }

  Future<void> pickDateTime() async {
    await datePickerHandler();
    if (selectedDateTime != null) {
      await timePickerHandler();
      if (selectedDateTime != null) {
        widget.onDateTimeChanged(selectedDateTime);
        print("final date time: $selectedDateTime");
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
            onTap: () async {
              await pickDateTime();
            },
            title: Text(
              selectedDateTime != null
                  ? "${selectedDateTime!.day}/${selectedDateTime!.month}/${selectedDateTime!.year} à ${selectedDateTime!.hour}:${selectedDateTime!.minute}"
                  : "Choisir une date et une heure",
            ),
          ),
        ),
      ],
    );
  }
}
