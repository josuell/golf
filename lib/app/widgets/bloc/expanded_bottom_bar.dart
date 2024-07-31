import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class ExpandedBottomBar extends StatefulWidget {
  final Widget child;
  final double? iconSize;
  final Color? iconColor;
  const ExpandedBottomBar({
    super.key,
    required this.child,
    this.iconSize,
    this.iconColor,
  });

  @override
  State<ExpandedBottomBar> createState() => _ExpandedBottomBarState();
}

class _ExpandedBottomBarState extends State<ExpandedBottomBar>
    with TickerProviderStateMixin {
  late Animation<double> expandAnimation;
  late AnimationController expandController;

  bool _isVisible = true;

  @override
  void initState() {
    super.initState();
    prepareAnimations();
  }

  void prepareAnimations() {
    expandController = AnimationController(
      vsync: this,
      animationBehavior: AnimationBehavior.preserve,
      duration: const Duration(
        milliseconds: 200,
      ),
    );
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
    expandController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.18),
            spreadRadius: 5,
            blurRadius: 7,
            offset: const Offset(0, -8),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 0, bottom: 10),
        child: Column(
          children: [
            Center(
              child: IconButton(
                icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, anim) => RotationTransition(
                          turns: child.key == const ValueKey('icon1')
                              ? Tween<double>(begin: 1, end: 0).animate(anim)
                              : Tween<double>(begin: 0, end: 1).animate(anim),
                          child: FadeTransition(opacity: anim, child: child),
                        ),
                    child: !_isVisible
                        // ? Icon(
                        //     FontAwesomeIcons.chevronUp,
                        //     key: const ValueKey('icon2'),
                        //     size: widget.iconSize ?? 14,
                        //     color: widget.iconColor ?? ColorsPallete.blue80,
                        //   )
                        ? SvgPicture.asset(
                            key: const ValueKey('icon2'),
                            AppIconAssets.chevronUp,
                            width: widget.iconSize ?? 14,
                            height: widget.iconSize ?? 14,
                            fit: BoxFit.cover,
                          )
                        // : Icon(
                        //     FontAwesomeIcons.chevronDown,
                        //     key: const ValueKey('icon1'),
                        //     size: widget.iconSize ?? 14,
                        //     color: widget.iconColor ?? ColorsPallete.blue80,
                        //   ),
                        : SvgPicture.asset(
                            key: const ValueKey('icon1'),
                            AppIconAssets.chevronDown,
                            width: widget.iconSize ?? 14,
                            height: widget.iconSize ?? 14,
                            fit: BoxFit.cover,
                          )),
                onPressed: () {
                  setState(() {
                    _isVisible = !_isVisible;
                    _runExpandCheck();
                  });
                },
              ),
            ),
            SizeTransition(
              axisAlignment: 5.0,
              sizeFactor: expandAnimation,
              child: widget.child,
            ),
          ],
        ),
      ),
    );
  }
}
