import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widgets/tag/selection_tag.dart';

class TagWithDropdown extends StatelessWidget {
  final List<String> dropdownList;
  final String tagText;
  final String? preffixText;
  final String? selectedValue;
  final void Function(int index, String value) onCallback;
  const TagWithDropdown({
    super.key,
    required this.dropdownList,
    required this.tagText,
    this.preffixText = "",
    required this.onCallback,
    this.selectedValue,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: SelectionTag(text: tagText)),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: LabelWithDropdown(
              dropdownList: dropdownList,
              preffixText: preffixText,
              selectedValue: selectedValue,
              onChange: (index, value) {
                onCallback(index, value);
              }),
        ),
      ],
    );
  }
}
