import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CollapsibleBloc extends StatefulWidget {
  final Widget? heading;
  final Widget content;
  final Color? iconColor;
  final double? iconSize;
  const CollapsibleBloc(
      {super.key,
      this.heading,
      required this.content,
      this.iconColor,
      this.iconSize});

  @override
  State<CollapsibleBloc> createState() => _CollapsiblePanelState();
}

class _CollapsiblePanelState extends State<CollapsibleBloc> {
  bool contentIsShown = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.heading == null
            ? Center(
                child: IconButton(
                    onPressed: () {
                      setState(() {
                        contentIsShown = !contentIsShown;
                      });
                    },
                    icon: Icon(
                      contentIsShown
                          ? FontAwesomeIcons.chevronUp
                          : FontAwesomeIcons.chevronDown,
                      size: widget.iconSize ?? 14,
                      color: widget.iconColor ?? ColorsPallete.blue80,
                    )),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  widget.heading!,
                  IconButton(
                      onPressed: () {
                        setState(() {
                          contentIsShown = !contentIsShown;
                        });
                      },
                      icon: Icon(
                        contentIsShown
                            ? FontAwesomeIcons.chevronUp
                            : FontAwesomeIcons.chevronDown,
                        size: widget.iconSize ?? 14,
                        color: widget.iconColor ?? ColorsPallete.blue80,
                      ))
                ],
              ),
        Visibility(
          visible: contentIsShown,
          child: widget.content,
        )
      ],
    );
  }
}
