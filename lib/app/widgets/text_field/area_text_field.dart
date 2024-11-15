import 'package:flutter/material.dart';

class AreaTextField extends StatefulWidget {
  final String? hintText;
  final String? label;
  final TextStyle? labelStyle;
  final TextEditingController? controller;
  final String? initialText;
  final TextStyle? textStyle;
  final void Function(String value)? onSubmit;
  final void Function(String value)? onChange;

  const AreaTextField({
    super.key,
    this.hintText,
    this.controller,
    this.label = "",
    this.labelStyle,
    this.initialText = "",
    this.textStyle,
    this.onSubmit,
    this.onChange,
  });

  @override
  State<AreaTextField> createState() => _AreaTextFieldState();
}

class _AreaTextFieldState extends State<AreaTextField> {
  String? initialValue;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return SizedBox(
      width: double.maxFinite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Visibility(
            visible: widget.label!.isNotEmpty,
            child: Text(
              widget.label!,
              style: widget.labelStyle ?? textTheme.displayMedium,
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          TextFormField(
            controller: widget.controller,
            initialValue: widget.initialText,
            onFieldSubmitted: (value) {
              if (widget.onSubmit != null) {
                widget.onSubmit!(value);
              }
            },
            onChanged: (value) {
              if (widget.onChange != null) {
                widget.onChange!(value);
              }
            },
            maxLines: 10,
            minLines: 4,
            style: widget.textStyle ?? textTheme.displayMedium,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              hintText: widget.hintText,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(16),
              ),
              fillColor: Colors.white,
              filled: true,
              hintStyle: widget.textStyle ?? textTheme.displayMedium,
            ),
          ),
        ],
      ),
    );
  }
}
