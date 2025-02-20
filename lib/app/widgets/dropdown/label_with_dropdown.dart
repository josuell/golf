import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class LabelWithDropdown extends StatefulWidget {
  final String? labelText;
  final int? labelIndex;
  final String? preffixText;
  final List<String> dropdownList;
  final bool? notAlignmentCenter;
  final void Function(int index, int labelIndex) onChange;
  final String? selectedValue;
  final bool? autoSelectLastIndex;
  final Axis? direction;
  final bool? isExpanded;
  final String? hintText;

  const LabelWithDropdown(
      {super.key,
      this.labelText = "",
      required this.dropdownList,
      required this.onChange,
      this.preffixText = "",
      this.selectedValue,
      this.labelIndex = 0,
      this.autoSelectLastIndex = false,
      this.direction = Axis.horizontal,
      this.isExpanded = true,
      this.hintText = "",
      this.notAlignmentCenter});

  @override
  State<LabelWithDropdown> createState() => _LabelWithDropdownState();
}

class _LabelWithDropdownState extends State<LabelWithDropdown> {
  final List<DropdownMenuItem<String>> dropdownItems = [];
  String? _selectedValue;
  int selectedIndex = 0;
  bool disableHint = false;

  @override
  void initState() {
    super.initState();
    if (widget.selectedValue != null) {
      _selectedValue = widget.selectedValue!;
    } else {
      if (widget.hintText!.isEmpty) {
        if (widget.autoSelectLastIndex!) {
          _selectedValue = widget.dropdownList.last;
        } else {
          _selectedValue = widget.dropdownList[0];
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return widget.direction! != Axis.horizontal
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Visibility(
                visible: widget.labelText!.isNotEmpty,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.labelText!,
                      style: textTheme.displayMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ColorsPallete.blue80,
                      ),
                    ),
                    // const Tooltip(
                    //   message: "test test",
                    //   triggerMode: TooltipTriggerMode.tap,
                    //   child: SizedBox(
                    //     width: 20,
                    //     child: Icon(
                    //       FontAwesomeIcons.circleQuestion,
                    //       size: 12.8,
                    //       color: ColorsPallete.blue80,
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
              const SizedBox(
                height: 4,
              ),
              DropdownButtonHideUnderline(
                child: DropdownButtonFormField2<String>(
                  key: UniqueKey(),
                  isExpanded: widget.isExpanded!,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(0),
                  ),
                  hint: Text(
                    widget.hintText!,
                    style: textTheme.displayMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: ColorsPallete.gray60,
                    ),
                  ),
                  items: widget.dropdownList
                      .map(
                        (
                          e,
                        ) =>
                            DropdownMenuItem<String>(
                          value: e,
                          child: (widget.notAlignmentCenter != null &&
                                  widget.notAlignmentCenter!)
                              ? Text(
                                  e,
                                  textAlign: TextAlign.center,
                                  style: textTheme.displayMedium!.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: ColorsPallete.blue80,
                                  ),
                                )
                              : Center(
                                  child: Text(
                                    e,
                                    textAlign: TextAlign.center,
                                    style: textTheme.displayMedium!.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: ColorsPallete.blue80,
                                    ),
                                  ),
                                ),
                        ),
                      )
                      .toList(),
                  value: _selectedValue,
                  onChanged: (value) {
                    _selectedValue = value;
                    for (var i = 0; i < widget.dropdownList.length; i++) {
                      if (widget.dropdownList[i] == value) {
                        setState(() {
                          selectedIndex = i;
                        });
                      }
                    }
                    widget.onChange(selectedIndex, widget.labelIndex!);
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
                        color: ColorsPallete.gray,
                      ),
                      color: Colors.white,
                    ),
                  ),
                  buttonStyleData: ButtonStyleData(
                    height: 48,
                    width: double.maxFinite,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: ColorsPallete.gray,
                      ),
                      color: Colors.white,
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
          )
        : Row(
            children: [
              Visibility(
                visible: widget.labelText!.isNotEmpty,
                child: Expanded(
                  child: Text(
                    widget.labelText!,
                    style: textTheme.displayMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: ColorsPallete.blue80,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButtonFormField2<String>(
                    isExpanded: true,
                    decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(0)),
                    items: widget.dropdownList
                        .map((
                          e,
                        ) =>
                            DropdownMenuItem<String>(
                              value: e,
                              child: (widget.notAlignmentCenter != null &&
                                      widget.notAlignmentCenter!)
                                  ? Text(
                                      e,
                                      textAlign: TextAlign.center,
                                      style: textTheme.displayMedium!.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: ColorsPallete.blue80,
                                      ),
                                    )
                                  : Center(

                                      child: AnnotatedRegion<SystemUiOverlayStyle>(
                                        value: SystemUiOverlayStyle.dark,
                                        child: MediaQuery(
                                            data: MediaQuery.of(context).copyWith(
                                              textScaler: const TextScaler.linear(.95),
                                            ),
                                        child: Text(
                                          e,
                                          textAlign: TextAlign.center,
                                          style:
                                              textTheme.displayMedium!.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: ColorsPallete.blue80,
                                          ),
                                        )),
                                      ),
                                    ),
                            ))
                        .toList(),
                    value: _selectedValue!,
                    onChanged: (value) {
                      _selectedValue = value;
                      for (var i = 0; i < widget.dropdownList.length; i++) {
                        if (widget.dropdownList[i] == value) {
                          setState(() {
                            selectedIndex = i;
                          });
                        }
                      }
                      widget.onChange(selectedIndex, widget.labelIndex!);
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
                          color: ColorsPallete.gray,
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
                          color: ColorsPallete.gray,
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
