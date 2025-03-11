import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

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
          Stack(
            children: [
              TextFormField(
                controller: widget.controller,
                initialValue: widget.initialText,
                onChanged: (value) {
                  initialValue = value;
                  if (widget.onChange != null) {
                    widget.onChange!(value);
                  }
                },
                maxLines: null,
                style: widget.textStyle ?? textTheme.displayMedium,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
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
              Positioned(
                right: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                     onTap: (){
                       if (widget.onSubmit != null) {
                         widget.onSubmit!(initialValue!);
                       }
                     },
                      child:
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      child: Container(
                        alignment: Alignment.center,
                        constraints: const BoxConstraints(maxWidth: 30, maxHeight: 30),
                        color: ColorsPallete.green60,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,

                          ),
                          child: const Icon(
                            FontAwesomeIcons.check,
                            color: ColorsPallete.green60,
                            size: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
