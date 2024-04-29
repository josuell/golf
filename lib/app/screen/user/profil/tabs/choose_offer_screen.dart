import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';

class ChooseOfferScreen extends StatefulWidget {
  const ChooseOfferScreen({super.key});

  @override
  State<ChooseOfferScreen> createState() => _ChooseOfferScreenState();
}

class _ChooseOfferScreenState extends State<ChooseOfferScreen> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 55,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "test",
            style: textTheme.titleMedium,
          ),
        ),
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CustomBackButton(),
        ),
      ),
      body: const SafeArea(
        child: Center(
          child: Text("test"),
        ),
      ),
    );
  }
}
