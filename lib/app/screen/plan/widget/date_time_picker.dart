import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';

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
      timePickerHandler(picked);
    }
  }

  Future<void> timePickerHandler(DateTime date) async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialEntryMode: TimePickerEntryMode.inputOnly,
      initialTime: selectedDateTime != null
          ? TimeOfDay(
              hour: selectedDateTime!.hour, minute: selectedDateTime!.minute)
          : TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        selectedDateTime = DateTime(
          date.year,
          date.month,
          date.day,
          picked.hour,
          picked.minute,
        );
      });
      widget.onDateTimeChanged(selectedDateTime);
    }
  }

  Future<void> pickDateTime() async {
    await datePickerHandler();
    if (selectedDateTime != null) {
      widget.onDateTimeChanged(selectedDateTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          word.dayAndHour,
          style: textTheme.displayMedium!.copyWith(
            fontWeight: FontWeight.bold,
            color: ColorsPallete.blue80,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () async {
            await pickDateTime();
          },
          child: Container(
            height: 48,
            width: double.maxFinite,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            decoration: BoxDecoration(
              color: ColorsPallete.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: ColorsPallete.gray,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    selectedDateTime != null
                        ? FormatStringUtils.formatDateTimeToLong(
                            selectedDateTime!,
                            Localizations.localeOf(context),
                          )
                        : word.chooseDateTime,
                    style: textTheme.displayMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: selectedDateTime != null
                          ? ColorsPallete.blue80
                          : ColorsPallete.gray60,
                    ),
                  ),
                ),
                const SizedBox(
                  height: double.maxFinite,
                  width: 16,
                  child: Icon(
                    FontAwesomeIcons.chevronDown,
                    size: 16,
                    color: ColorsPallete.blue80,
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
