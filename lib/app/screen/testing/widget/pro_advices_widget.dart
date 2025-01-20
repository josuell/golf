import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/pro_tips.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class ProAdvicesWidget extends StatefulWidget {
  final ProTips proTips;
  final double? iconSize;
  final Color? iconColor;
  const ProAdvicesWidget({super.key, required this.proTips, this.iconSize, this.iconColor});

  @override
  State<ProAdvicesWidget> createState() => _ProAdvicesWidgetState();
}

class _ProAdvicesWidgetState extends State<ProAdvicesWidget> with TickerProviderStateMixin {
  bool showAllText = false;

  late Animation<double> expandAnimation;
  late AnimationController expandController;

  @override
  void initState() {
    super.initState();
    prepareAnimations();
  }

  void prepareAnimations() {
    expandController = AnimationController(
      vsync: this,
      animationBehavior: AnimationBehavior.preserve,
      lowerBound: 0.5,
      upperBound: 1.0,
      duration: const Duration(
        milliseconds: 300,
      ),
    );
    expandAnimation = CurvedAnimation(
      parent: expandController,
      curve: Curves.fastOutSlowIn,
    );
    expandController.value = 0.5;
  }

  void _runExpandCheck() {
    if (showAllText) {
      showAllText = false;
      expandController.forward();
    } else {
      showAllText = true;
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
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: () {
        setState(() {
          _runExpandCheck();
        });
      },
      child: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: ColorsPallete.blue,
            ),
            child: ListTile(
              title: Text(
                word.proAdvice,
                style: textTheme.displayLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                switchInCurve: Curves.decelerate,
                switchOutCurve: Curves.decelerate,
                transitionBuilder: (child, anim) => SizeTransition(
                  sizeFactor: child.key == const ValueKey('text1')
                      ? Tween<double>(begin: 1, end: 0).animate(anim)
                      : Tween<double>(begin: 0, end: 1).animate(anim),
                  child: FadeTransition(opacity: anim, child: child),
                ),
                child: showAllText
                    ? Text(
                        key: const ValueKey("text2"),
                        widget.proTips.tips,
                        style: textTheme.displaySmall!,
                      )
                    : Text(
                        widget.proTips.tips,
                        style: textTheme.displaySmall!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
              ),
              leading: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  NetworkCircleAvatar(
                    size: 37,
                    borderColor: ColorsPallete.blue80,
                    imageUrl: widget.proTips.imageUrl,
                  ),
                  Text(widget.proTips.name),
                ],
              ),
            ),
          ),
          Positioned(
            top: 20,
            right: 20,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, anim) => RotationTransition(
                turns: child.key == const ValueKey('icon1')
                    ? Tween<double>(begin: 1, end: 0).animate(anim)
                    : Tween<double>(begin: 0, end: 1).animate(anim),
                child: FadeTransition(opacity: anim, child: child),
              ),
              child: !showAllText
                  ? Icon(
                      FontAwesomeIcons.chevronUp,
                      key: const ValueKey('icon2'),
                      size: widget.iconSize ?? 14,
                      color: widget.iconColor ?? ColorsPallete.blue90,
                    )
                  : Icon(
                      FontAwesomeIcons.chevronDown,
                      key: const ValueKey('icon1'),
                      size: widget.iconSize ?? 14,
                      color: widget.iconColor ?? ColorsPallete.blue90,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
