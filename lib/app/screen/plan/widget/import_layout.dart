import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/header.dart';

class ImportLayout extends StatelessWidget {
  final Widget content;
  const ImportLayout({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            const HeaderPlan(),
            Expanded(
              child: Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 16),
                 child: content,
              ),
            )
          ],
        ),
      ),
    );
  }
}