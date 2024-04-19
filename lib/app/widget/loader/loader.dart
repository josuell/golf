import 'package:flutter/material.dart';
import 'package:flutter_animated_loadingkit/flutter_animated_loadingkit.dart';

class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) {
    return const AnimatedLoadingSpiralLines(
      numberOfLines: 2,
      strokeWidth: 3,
      color: Colors.black,
    );
  }
}
