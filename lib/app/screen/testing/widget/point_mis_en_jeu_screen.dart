import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';


class PointMisEnJeuScreen extends StatefulWidget {
  const PointMisEnJeuScreen({super.key});

  @override
  State<PointMisEnJeuScreen> createState() => _PointMisEnJeuScreenState();
}

class _PointMisEnJeuScreenState extends State<PointMisEnJeuScreen> {
  List<bool> putBall =List.filled(14, false,growable: true);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 5.0,
          mainAxisSpacing: 5.0,
        ),
        shrinkWrap: true,
        itemCount: 14,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: Text(
                  "Balle ${index+1}",
                  style: const TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Out",
                      style: TextStyle(color: Colors.white,fontSize: 10,fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                      child: Switch(
                        activeTrackColor: ColorsPallete.green60,
                          activeColor: Colors.white,
                          value: putBall[index],
                          onChanged: (value) {
                            putBall[index] = value;
                            setState(() {});
                          }),
                    ),
                    const Text(
                      "In",
                      style: TextStyle(color:Colors.white,fontSize: 10,fontWeight: FontWeight.bold),
                    ),

                  ],
                ),
              )
            ],
          );
        });
  }
}
