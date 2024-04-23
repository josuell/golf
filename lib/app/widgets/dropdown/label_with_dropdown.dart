import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class LabelWithDropdown extends StatefulWidget {
  final String? labelText;
  final String? preffixText;
  final List<String> dropdownList;
  final void Function(int index, String value) onChange;
  final String? selectedValue;
  const LabelWithDropdown({
    super.key,
    this.labelText = "",
    required this.dropdownList,
    required this.onChange,
    this.preffixText = "",
    this.selectedValue,
  });

  @override
  State<LabelWithDropdown> createState() => _LabelWithDropdownState();
}

class _LabelWithDropdownState extends State<LabelWithDropdown> {
  final List<DropdownMenuItem<String>> dropdownItems = [];
  String? selectedValue;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    if (widget.selectedValue != null) {
      selectedValue = widget.selectedValue!;
    } else {
      selectedValue = widget.dropdownList[0];
    }
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Visibility(
          visible: widget.labelText!.isNotEmpty,
          child: Expanded(
            child: Text(
              widget.labelText!,
              style: textTheme.displayMedium!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Expanded(
          child: DropdownButtonHideUnderline(
            child: DropdownButtonFormField2<String>(
              isExpanded: true,
              decoration: const InputDecoration(
                  border: InputBorder.none, contentPadding: EdgeInsets.all(0)),
              items: widget.dropdownList
                  .map((
                    e,
                  ) =>
                      DropdownMenuItem<String>(
                        value: e,
                        child: Center(
                          child: Text(
                            e,
                            textAlign: TextAlign.center,
                            style: textTheme.displayMedium!.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ))
                  .toList(),
              value: selectedValue!,
              onChanged: (value) {
                print("Tonga ato");
                // setState(() {
                for (var i = 0; i < widget.dropdownList.length; i++) {
                  if (widget.dropdownList[i] == value) {
                    setState(() {
                      selectedIndex = i;
                    });
                  }
                }
                // });
                print("Tonga ato");
                widget.onChange(selectedIndex, value!);
              },
              iconStyleData: const IconStyleData(
                icon: Icon(
                  FontAwesomeIcons.chevronDown,
                  size: 16,
                  color: ColorsPallete.blue80,
                ),
              ),
              dropdownStyleData: DropdownStyleData(
                elevation: 0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: ColorsPallete.grey,
                  ),
                  color: Colors.white,
                ),
              ),
              buttonStyleData: ButtonStyleData(
                height: 55,
                width: double.maxFinite,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: ColorsPallete.grey,
                  ),
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
        Visibility(
          visible: widget.preffixText!.isNotEmpty,
          child: Row(
            children: [
              const SizedBox(
                width: 5,
              ),
              SizedBox(
                width: 35,
                child: Text(
                  widget.preffixText!,
                  textAlign: TextAlign.end,
                  style: textTheme.displayLarge,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
