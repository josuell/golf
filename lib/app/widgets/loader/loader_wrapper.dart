import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoaderWrapper extends StatelessWidget {
  final bool isLoading;
  final Widget child;
  const LoaderWrapper({
    super.key,
    required this.child,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      color: Colors.transparent,
      inAsyncCall: isLoading,
      progressIndicator: const Loader(),
      child: child,
    );
  }
}
