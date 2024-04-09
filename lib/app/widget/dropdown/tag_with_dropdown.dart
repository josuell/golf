import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widget/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widget/tag/selection_tag.dart';

class TagWithDropdown extends StatefulWidget {
  final List<String> dropdownList;
  final String tagText;
  final String? preffixText;
  const TagWithDropdown({
    super.key,
    required this.dropdownList,
    required this.tagText,
    this.preffixText = "",
  });

  @override
  State<TagWithDropdown> createState() => _TagWithDropdownState();
}

class _TagWithDropdownState extends State<TagWithDropdown> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: SelectionTag(text: widget.tagText)),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: LabelWithDropdown(
              dropdownList: widget.dropdownList,
              preffixText: widget.preffixText,
              onCallback: (value) {
                print(value);
              }),
        ),
      ],
    );
  }
}
