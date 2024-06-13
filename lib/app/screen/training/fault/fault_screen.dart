import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class FaultScreen extends StatefulWidget {
  const FaultScreen({super.key});

  @override
  State<FaultScreen> createState() => _FaultScreenState();
}

class _FaultScreenState extends State<FaultScreen> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(title: word.trainingFault)
          ],
        )
      ),
    );
  }
}
