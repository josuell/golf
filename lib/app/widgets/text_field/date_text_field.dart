import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/text_field_utils.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:intl/intl.dart';

class DateTextField extends StatefulWidget {
  final void Function(String value) onValueChanged;
  final void Function(bool hasError)? fieldValidatorStatus;

  const DateTextField({
    super.key,
    required this.onValueChanged,
    this.fieldValidatorStatus,
  });

  @override
  State<DateTextField> createState() => _DateTextFieldState();
}

class _DateTextFieldState extends State<DateTextField> {
  bool dateFieldValidate = false;
  TextEditingController dateInputController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () async {
            List<DateTime?>? datePicked = await datePicker(word, textTheme);

            setState(() {
              String formattedDateString =
                  DateFormat("yyyy/MM/dd", "fr_FR").format(datePicked![0]!);
              dateFieldValidate = formattedDateString.isNotEmpty;
              dateInputController.text = formattedDateString;
            });

            widget.onValueChanged(dateInputController.text);
            widget.fieldValidatorStatus!(dateFieldValidate);
          },
          child: CustomTextField(
            hintText: "DD/MM/YYYY",
            controller: dateInputController,
            labelText: "Date",
            inputType: TextInputType.datetime,
            onChange: (value) {},
            enableInput: false,
            validator: (value) {
              return null;
            },
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Visibility(
          visible: !dateFieldValidate,
          child: Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Row(
              children: [
                Icon(
                  TextFieldUtils.inputFormIcon(InputFormType.error),
                  size: 12.8,
                  color: TextFieldUtils.inputFormColor(InputFormType.error),
                ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  word.caseEmptyError,
                  style: textTheme.displaySmall!.copyWith(
                    color: TextFieldUtils.inputFormColor(InputFormType.error),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<List<DateTime?>?> datePicker(
      AppLocalizations word, TextTheme textTheme) async {
    List<DateTime?>? dateSelected = await showCalendarDatePicker2Dialog(
      context: context,
      dialogBackgroundColor: Colors.white,
      config: CalendarDatePicker2WithActionButtonsConfig(
        calendarType: CalendarDatePicker2Type.single,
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
        okButton: Padding(
          padding: const EdgeInsets.only(left: 30, right: 30),
          child: Text(
            "OK",
            style: textTheme.displayMedium!.copyWith(
              color: ColorsPallete.blue80,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        buttonPadding: const EdgeInsets.symmetric(horizontal: 5),
      ),
      dialogSize: const Size(325, 400),
      borderRadius: BorderRadius.circular(30),
    );
    return dateSelected;
  }
}
