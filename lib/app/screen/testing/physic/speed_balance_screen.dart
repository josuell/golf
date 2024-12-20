import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/utils/common.dart';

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
    AppLocalizations word = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      child: Column(
        children: [
          speedContainer(
            mesure: physicReport.getSpeedString(),
            unit: "mph",
            color: ColorsPallete.blue20,
            isTop: false,
            title: word.yourSpeed,
            message: physicReport.speedDescription!,
          ),
          arrowToggle(),
          Visibility(
            visible: isExpanded,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                detailSpeedTest(
                  word,
                  "carry",
                  physicReport.getDistanceCarry(),
                  physicReport.getDriverCarry(),
                  physicReport.getIronSeven(),
                  physicReport.getCarryTooltip(),
                ),
                detailSpeedTest(
                  word,
                  "total",
                  physicReport.getDistanceTotalString(),
                  physicReport.getDriverTotal(),
                  physicReport.getIronSeven(),
                  physicReport.getTotalTooltip(),
                ),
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

  Widget detailSpeedTest(AppLocalizations word, String type, String distance,
      String driver, String ironSeven, String tooltip) {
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
            Tooltip(
              message: tooltip,
              triggerMode: TooltipTriggerMode.tap,
              child: const SizedBox(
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
        const SizedBox(
          height: 7,
        ),
        Row(
          // mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
                child: speedContainer(
                    title: word.recent,
                    message: "Drive",
                    unit: word.meters,
                    mesure: distance,
                    color: ColorsPallete.orange60,
                    isTop: true)),
            Expanded(
                child: speedContainer(
                    title: word.maxPotential,
                    message: "Drive",
                    unit: word.meters,
                    mesure: driver,
                    color: ColorsPallete.green60,
                    isTop: true)),
            Expanded(
                child: speedContainer(
                    title: word.maxPotential,
                    message: word.ironSeven,
                    mesure: ironSeven,
                    unit: word.meters,
                    color: ColorsPallete.green60,
                    isTop: true)),
          ],
        )
      ],
    );
  }

  Column titleContent(String title, String message) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        const SizedBox(
          height: 2,
        ),
        Text(
          message,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.white),
        ),
      ],
    );
  }

  Widget speedContainer(
      {required String title,
      required String message,
      required String mesure,
      required String unit,
      required Color color,
      required bool isTop}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isTop) titleContent(title, message),
        const SizedBox(
          height: 4,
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
                unit,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .displaySmall!
                    .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 4,
        ),
        if (!isTop) titleContent(title, message),
      ],
    );
  }

// Widget speedContainer({
//   required String title,
//   required String message,
//   required String mesure,
//   required String unite,
//   required Color color,
//   required bool isTop,
// }) {
//   return Column(
//     mainAxisSize: MainAxisSize.min,
//     children: [
//       Visibility(
//         visible: isTop,
//         child: ListTile(
//           contentPadding: EdgeInsets.zero,
//           title: Text(
//             title,
//             textAlign: TextAlign.center,
//             style: Theme.of(context)
//                 .textTheme
//                 .displayLarge!
//                 .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
//           ),
//           subtitle: Text(
//             message,
//             textAlign: TextAlign.center,
//             style:
//                 Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.white),
//           ),
//         ),
//       ),
//       Container(
//         width: 83,
//         height: 78,
//         decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               mesure,
//               textAlign: TextAlign.center,
//               style:
//                   Theme.of(context).textTheme.titleSmall!.copyWith(color: Colors.white),
//             ),
//             Text(
//               unite,
//               textAlign: TextAlign.center,
//               style: Theme.of(context)
//                   .textTheme
//                   .displaySmall!
//                   .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//       ),
//       Visibility(
//         visible: !isTop,
//         child: ListTile(
//           contentPadding: EdgeInsets.zero,
//           title: Center(
//             child: Text(
//               title,
//               textAlign: TextAlign.center,
//               style: Theme.of(context)
//                   .textTheme
//                   .displayLarge!
//                   .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
//             ),
//           ),
//           subtitle: Text(
//             message,
//             textAlign: TextAlign.center,
//             style:
//                 Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.white),
//           ),
//         ),
//       ),
//     ],
//   );
// }
}
