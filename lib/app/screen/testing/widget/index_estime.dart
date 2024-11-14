import 'package:flutter/material.dart';

import '../../../../core/theme/color_pallete.dart';

class IndexEstime extends StatefulWidget {
  final double? indexEstime;

  const IndexEstime({this.indexEstime, super.key});

  @override
  State<IndexEstime> createState() => _IndexEstimeState();
}

class _IndexEstimeState extends State<IndexEstime> {
  double? myIndex = 0.0;

  @override
  void initState() {
    super.initState();
    myIndex = widget.indexEstime;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Stack(
          children: [
            Container(
              width: 79,
              height: 78,
              decoration: BoxDecoration(
                  color: ColorsPallete.green60,
                  shape: BoxShape.circle,
                  border: Border.all(color: ColorsPallete.green90, width: 2)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    (myIndex != null) ? "$myIndex" : "-",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "Hcp",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                    color: ColorsPallete.blue10,
                    shape: BoxShape.circle,
                    border: Border.all(color: ColorsPallete.green90, width: 2)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/putter-1.png')
                  ],
                ),
              ),
            ),
          ],
        ),
        const Text(
          "Index estimé",
          style: TextStyle(
              fontWeight: FontWeight.bold, color: ColorsPallete.blue80),
        )
      ],
    );
  }
}
