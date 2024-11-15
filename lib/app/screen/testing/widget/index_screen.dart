import 'package:flutter/material.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../widgets/progress/custom_circular_progress.dart';
import 'index_estime.dart';

class IndexScreen extends StatefulWidget {
  final double? hcp;
  const IndexScreen({this.hcp,super.key});

  @override
  State<IndexScreen> createState() => _IndexScreenState();
}

class _IndexScreenState extends State<IndexScreen> {
  double? indexHcp;

  @override
  void initState() {
    super.initState();
    indexHcp = widget.hcp;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        color: ColorsPallete.blue,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(

            mainAxisAlignment: MainAxisAlignment.spaceAround,
            mainAxisSize: MainAxisSize.min,
            children: [
               Expanded(child: IndexEstime(indexEstime: indexHcp,)),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 1,
                    height: 100,
                    color: ColorsPallete.blue80,
                  ),
                ],
              ),
               Expanded(
                child: CustomCircularProgress(
                  radius: 40,
                  lineWidth: 10,
                  textPadding: const EdgeInsets.all(0.0),
                  labelValue: "31",
                  labelIndicator: "",
                  backgroundColor: ColorsPallete.blue10,
                  title: "Total de points",
                  titleStyle: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
                  color: ColorsPallete.green60,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
