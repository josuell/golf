import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/physic_testing_provider.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../models/testing/physic/physic_report.dart';

class SpeedBalanceScreen extends StatefulWidget {
  final PhysicReport physicReport;

  const SpeedBalanceScreen(this.physicReport, {super.key});

  @override
  State<SpeedBalanceScreen> createState() => _SpeedBalanceScreenState();
}

class _SpeedBalanceScreenState extends State<SpeedBalanceScreen> {
  late PhysicReport physicReport;
  bool isExpanded = false;

  @override
  void initState() {
    physicReport = widget.physicReport;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          speedContainer(
            mesure: physicReport.getSpeedString(),
            unite: "mph",
            color: ColorsPallete.blue20,
            isTop: false,
            title: 'Votre vitesse',
            message: physicReport.proTips.tips ?? '',
          ),
          arrowToggle(),
          Visibility(
            visible: isExpanded,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                detailSpeedTest("carry", physicReport.getDistanceCarry(),
                    physicReport.getDriverCarry(), physicReport.getIronSeven()),
                detailSpeedTest("total", physicReport.getDistanceTotalString(),
                    physicReport.getDriverTotal(), physicReport.getIronSeven()),
              ],
            ),
          )
        ],
      ),
    );
  }

  Visibility arrowToggle() {
    return Visibility(
      visible: isExpanded != null,
      child: IconButton(
        onPressed: () {
          setState(() {
            isExpanded = !isExpanded;
          });
        },
        icon: Icon(
          isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
          color: Colors.white,
          size: 24,
        ),
      ),
    );
  }

  Widget detailSpeedTest(String type, String distance, String driver, String ironSeven) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Distance $type",
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            const Gap(8),
            const Tooltip(
              message: "",
              triggerMode: TooltipTriggerMode.tap,
              child: SizedBox(
                width: 24,
                child: Icon(
                  FontAwesomeIcons.circleQuestion,
                  size: 24,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        Row(
          // mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
                child: speedContainer(
                    title: "Actuel",
                    message: "Drive",
                    mesure: distance,
                    unite: "mètres",
                    color: ColorsPallete.orange60,
                    isTop: true)),
            Expanded(
                child: speedContainer(
                    title: "Potentiel max",
                    message: "Drive",
                    mesure: driver,
                    unite: "mètres",
                    color: ColorsPallete.green60,
                    isTop: true)),
            Expanded(
                child: speedContainer(
                    title: "Potentiel max",
                    message: "Fer 7",
                    mesure: ironSeven,
                    unite: "mètres",
                    color: ColorsPallete.green60,
                    isTop: true)),
          ],
        )
      ],
    );
  }

  Widget speedContainer({
    required String title,
    required String message,
    required String mesure,
    required String unite,
    required Color color,
    required bool isTop,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Visibility(
          visible: isTop,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              message,
              textAlign: TextAlign.center,
              style:
                  Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.white),
            ),
          ),
        ),
        Container(
          width: 83,
          height: 78,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                mesure,
                textAlign: TextAlign.center,
                style:
                    Theme.of(context).textTheme.titleSmall!.copyWith(color: Colors.white),
              ),
              Text(
                unite,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .displaySmall!
                    .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Visibility(
          visible: !isTop,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            title: Center(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .displayLarge!
                    .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            subtitle: Text(
              message,
              textAlign: TextAlign.center,
              style:
                  Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
