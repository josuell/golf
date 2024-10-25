import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CollapsibleBloc extends StatefulWidget {
  final Widget? heading;
  final Widget content;
  final Color? iconColor;
  final double? iconSize;

  const CollapsibleBloc({
    super.key,
    this.heading,
    required this.content,
    this.iconColor,
    this.iconSize,
  });

  @override
  State<CollapsibleBloc> createState() => _CollapsiblePanelState();
}

class _CollapsiblePanelState extends State<CollapsibleBloc>
    with TickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;
  late Animation<double> expandAnimation;
  late AnimationController expandController;

  bool _isVisible = true;
  int _currIndex = 1;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    animation = Tween<double>(begin: 0.0, end: 1.0).animate(controller);
    prepareAnimations();
  }

  void prepareAnimations() {
    expandController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    expandAnimation = CurvedAnimation(
      parent: expandController,
      curve: Curves.fastOutSlowIn,
    );

    expandController.value = 1.0;
  }

  void _runExpandCheck() {
    if (_isVisible) {
      expandController.forward();
    } else {
      expandController.reverse();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    expandController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widget.heading == null
              ? Center(
                  child: IconButton(
                    icon: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder: (child, anim) => RotationTransition(
                        turns: child.key == const ValueKey('icon1')
                            ? Tween<double>(begin: 1, end: 0).animate(anim)
                            : Tween<double>(begin: 0, end: 1).animate(anim),
                        child: FadeTransition(opacity: anim, child: child),
                      ),
                      child: _currIndex == 0
                          ? Icon(
                              FontAwesomeIcons.chevronDown,
                              key: const ValueKey('icon1'),
                              size: widget.iconSize ?? 14,
                              color: widget.iconColor ?? ColorsPallete.blue80,
                            )
                          : Icon(
                              FontAwesomeIcons.chevronUp,
                              key: const ValueKey('icon2'),
                              size: widget.iconSize ?? 14,
                              color: widget.iconColor ?? ColorsPallete.blue80,
                            ),
                    ),
                    onPressed: () {
                      setState(() {
                        _currIndex = _currIndex == 0 ? 1 : 0;
                        _isVisible = !_isVisible;
                        _runExpandCheck();
                      });
                    },
                  ),
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: widget.heading!),
                    // const Spacer(),
                    IconButton(
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (child, anim) => RotationTransition(
                          turns: child.key == const ValueKey('icon1')
                              ? Tween<double>(begin: 1, end: 0).animate(anim)
                              : Tween<double>(begin: 0, end: 1).animate(anim),
                          child: FadeTransition(opacity: anim, child: child),
                        ),
                        child: _currIndex == 0
                            ? Icon(
                                FontAwesomeIcons.chevronDown,
                                key: const ValueKey('icon1'),
                                size: widget.iconSize ?? 16,
                                color: widget.iconColor ?? ColorsPallete.blue80,
                              )
                            : Icon(
                                FontAwesomeIcons.chevronUp,
                                key: const ValueKey('icon2'),
                                size: widget.iconSize ?? 16,
                                color: widget.iconColor ?? ColorsPallete.blue80,
                              ),
                      ),
                      onPressed: () {
                        setState(() {
                          _currIndex = _currIndex == 0 ? 1 : 0;
                          _isVisible = !_isVisible;
                          _runExpandCheck();
                        });
                      },
                    )
                  ],
                ),
          SizeTransition(
            axisAlignment: 1.0,
            sizeFactor: expandAnimation,
            child: widget.content,
          ),
          AnimatedContainer(
            height: _isVisible ? 10 : 0,
            duration: const Duration(milliseconds: 300),
          )
        ],
      ),
    );
  }
}
