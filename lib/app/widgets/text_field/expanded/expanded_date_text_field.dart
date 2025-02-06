import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:intl/intl.dart';

class ExpandedDateTextField extends StatefulWidget {
  final void Function(String valueParsed, DateTime dateTime) onValueChanged;
  final void Function(bool hasError)? fieldValidatorStatus;
  final String? initialValue;
  final double? height;
  final Color? dividerColor;
  final bool? addDivider;

  const ExpandedDateTextField({
    super.key,
    required this.onValueChanged,
    this.fieldValidatorStatus,
    this.initialValue,
    this.height = 50,
    this.dividerColor,
    this.addDivider = true,
  });

  @override
  State<ExpandedDateTextField> createState() => _ExpandedDateTextFieldState();
}

class _ExpandedDateTextFieldState extends State<ExpandedDateTextField> {
  bool dateFieldValidate = false;
  TextEditingController dateInputController = TextEditingController();

  String _parseDate(String dateString) {
    DateTime date = DateTime.tryParse(dateString)!;
    String formattedDateString = DateFormat("dd/MM/yyyy").format(date);
    return formattedDateString;
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (widget.initialValue != null) {
        setState(() {
          dateInputController.text = _parseDate(widget.initialValue!);
        });
      }
    });
  }

  String _formatDateWithTimeZone(DateTime date) {
    String timeZoneOffset = date.timeZoneOffset.inHours >= 0 ? '+00:00' : '-00:00';

    return '${date.toIso8601String().split('.')[0]}$timeZoneOffset';
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: () async {
        String apiDateFormat = "";
        DateTime? date;
        if (widget.initialValue != null) {
          date = DateTime.tryParse(widget.initialValue!)!;
        }
        List<DateTime?>? datePicked = await datePicker(word, textTheme, currentDate: date);
        setState(() {
          if (datePicked != null) {
            apiDateFormat = _formatDateWithTimeZone(datePicked[0]!);
            String formattedDateString = DateFormat("dd/MM/yyyy", "fr_FR").format(datePicked[0]!);
            dateFieldValidate = true;
            dateInputController.text = formattedDateString;
          } else {
            if (dateInputController.text.isEmpty) {
              dateFieldValidate = false;
            } else {
              dateFieldValidate = true;
            }
          }
        });

        widget.onValueChanged(apiDateFormat, datePicked![0]!);
        if (widget.fieldValidatorStatus != null) {
          widget.fieldValidatorStatus!(dateFieldValidate);
        }
      },
      child: SizedBox(
        height: widget.height,
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      "Date",
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      controller: dateInputController,
                      keyboardType: TextInputType.datetime,
                      onChanged: (value) {},
                      enabled: false,
                      textAlign: TextAlign.end,
                      style: textTheme.displayMedium,
                      decoration: const InputDecoration(
                        hintText: "DD/MM/YYYY",
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Visibility(
              visible: widget.addDivider!,
              child: Divider(
                color: widget.dividerColor ?? ColorsPallete.gray30,
                height: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<List<DateTime?>?> datePicker(AppLocalizations word, TextTheme textTheme, {DateTime? currentDate}) async {
    List<DateTime?>? dateSelected = await showCalendarDatePicker2Dialog(
      context: context,
      dialogBackgroundColor: Colors.white,
      config: CalendarDatePicker2WithActionButtonsConfig(
        calendarType: CalendarDatePicker2Type.single,
        firstDate: DateTime(1900),
        currentDate: currentDate,
        centerAlignModePicker: true,
        selectedDayHighlightColor: ColorsPallete.blue80,
        selectedRangeHighlightColor: ColorsPallete.blue80,
        todayTextStyle: textTheme.displayMedium!.copyWith(
          color: ColorsPallete.blue80,
          fontWeight: FontWeight.bold,
        ),
        controlsTextStyle: textTheme.titleSmall!.copyWith(
          color: ColorsPallete.blue80,
          fontWeight: FontWeight.bold,
        ),
        weekdayLabelTextStyle: textTheme.displayMedium!.copyWith(
          color: ColorsPallete.blue80,
          fontWeight: FontWeight.bold,
        ),
        cancelButton: Text(
          word.cancel,
          style: textTheme.displayMedium!.copyWith(
            color: ColorsPallete.blue80,
            fontWeight: FontWeight.bold,
          ),
        ),
        okButton: Container(
          margin: const EdgeInsets.only(right: 16),
          child: Text(
            "OK",
            style: textTheme.displayMedium!.copyWith(
              color: ColorsPallete.blue80,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        buttonPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      ),
      dialogSize: const Size(325, 430),
      borderRadius: BorderRadius.circular(30),
    );
    return dateSelected;
  }
}
