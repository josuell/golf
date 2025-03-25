import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../constants/app_icon_assets.dart';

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
  late FocusNode _focusNode;
  bool isClicked = false;
  String? initialValue;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
    initialValue = widget.initialText;
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      isClicked = _focusNode.hasFocus;
    });
    if (isClicked) {
      print('TextField is clicked');
    } else {
      print('TextField is not clicked');
    }
  }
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
              GestureDetector(
                onTap: () {
                  FocusScope.of(context).requestFocus(_focusNode);
                },
                child:  TextFormField(
                  focusNode: _focusNode,
                  controller: widget.controller,
                  initialValue: initialValue,
                  onChanged: (value) {
                    setState(() {
                      initialValue = value;
                      if (widget.onChange != null) {
                        widget.onChange!(value);
                      }
                    });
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
              ),
              Positioned(
                right: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: InkWell(
                    onTap: () {
                      if (widget.onSubmit != null) {
                        if (initialValue != null) {
                          widget.onSubmit!(initialValue!);
                         setState(() {
                           isClicked = false;
                         });
                        }
                      }
                    },
                    child: SvgPicture.asset(
                      isClicked?AppIconAssets.checkNote:
                      AppIconAssets.checkNoteGray,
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
