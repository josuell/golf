import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CustomShader extends StatefulWidget {
  final double? width;
  final double? height;
  const CustomShader({
    super.key,
    this.width,
    this.height,
  });

  @override
  State<CustomShader> createState() => _CustomShaderState();
}

class _CustomShaderState extends State<CustomShader>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Color?> _animation1;
  late Animation<Color?> _animation2;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));

    _animation1 =
        ColorTween(begin: ColorsPallete.blue50, end: ColorsPallete.blue)
            .animate(_animationController);
    _animation2 =
        ColorTween(begin: ColorsPallete.blue50, end: ColorsPallete.blue)
            .animate(_animationController);

    _animationController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, _) {
        return Container(
          height: widget.height ?? double.maxFinite,
          width: widget.width ?? double.maxFinite,
          decoration: BoxDecoration(
            color: ColorsPallete.blue80,
            gradient: LinearGradient(
              colors: [
                _animation1.value!,
                _animation2.value!,
              ],
            ),
          ),
        );
      },
    );
  }
}
