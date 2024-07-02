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
    return GestureDetector(
      onTap: () async {
        String apiDateFormat = "";
        List<DateTime?>? datePicked = await datePicker(word, textTheme);
        setState(() {
          if (datePicked != null) {
            apiDateFormat =
                DateFormat("yyyy/MM/dd", "fr_FR").format(datePicked[0]!);
            String formattedDateString =
                DateFormat("dd/MM/yyyy", "fr_FR").format(datePicked[0]!);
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

        widget.onValueChanged(apiDateFormat);
        widget.fieldValidatorStatus!(dateFieldValidate);
      },
      child: CustomTextField(
        hintText: "DD/MM/YYYY",
        controller: dateInputController,
        labelText: "Date",
        inputType: TextInputType.datetime,
        activateErrorBorder: dateFieldValidate,
        onChange: (value) {},
        enableInput: false,
        validator: (value) {
          if (!dateFieldValidate) {
            return {
              InputFormType.error: word.caseEmptyError,
            };
          } else {
            return {
              InputFormType.normal: "",
            };
          }
        },
        fieldValidatorStatus: (hasError) {},
      ),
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
