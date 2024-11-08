import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../widgets/button/custom_button.dart';

class BoosterPage extends StatefulWidget {
  final String nameTest;
  const BoosterPage(this.nameTest,{super.key});

  @override
  State<BoosterPage> createState() => _BoosterPageState();
}

class _BoosterPageState extends State<BoosterPage> {
  late String nametest ;

  @override
  void initState() {
    super.initState();
    nametest = widget.nameTest;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8.0),
                    child: Center(
                      child: Text(
                        "Nous vous reccommandons:",
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            wordSpacing: 2.0,
                            color: ColorsPallete.blue80, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Container(
                      height: 94,
                      width: 300,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: Image.asset('assets/images/putter-2.png'))
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Container(
                    width: 1,
                    height: 60,
                    color: ColorsPallete.blue80,
                  ),
                  const Center(child: Text("Où",style: TextStyle(
                      color: ColorsPallete.blue80, fontWeight: FontWeight.bold))),
                  Container(
                    width: 1,
                    height: 60,
                    color: ColorsPallete.blue80,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                // mainAxisSize: MainAxisSize.min,
                children: [
                   Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Center(
                      child: Text(
                        "Je veux booster mon $nametest",
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            wordSpacing: 2.0,
                            color: ColorsPallete.blue80, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Container(
                      height: 94,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: Image.asset('assets/images/putter-1.png'))
                ],
              ),
            ),
          ],
        ),
        const Gap(16),
        CustomButton(
            backgroundColor: ColorsPallete.green80,
            borderColor: Colors.transparent,
            text: Text(
              "terminser le test".toUpperCase(),
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white),
            ),
            onPressed: () {})
      ],
    );
  }
}
