import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CollapsibleBloc extends StatefulWidget {
  final Widget heading;
  final Widget content;
  const CollapsibleBloc(
      {super.key, required this.heading, required this.content});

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
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            widget.heading,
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
                  size: 14,
                  color: ColorsPallete.blue80,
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
