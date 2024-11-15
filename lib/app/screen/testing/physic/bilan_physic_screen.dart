import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../widgets/bar/custom_app_bar.dart';

class BilanPhysicScreen extends StatefulWidget {
  final String title;

  const BilanPhysicScreen(this.title, {super.key});

  @override
  State<BilanPhysicScreen> createState() => _BilanPhysicScreenState();
}

class _BilanPhysicScreenState extends State<BilanPhysicScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: CustomAppBar(
              title: widget.title,
            ),
          ),
          Container(
            color: ColorsPallete.blue80,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                child: ListTile(
                  title: const Text('Conseil du pro'),
                  subtitle: const Text(
                      "Vous êtes un joueur souple, cependant vous pourrez améliorer certaine rotation...."),
                  leading: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Container(
                            height: 37,
                            width: 37,
                            decoration: BoxDecoration(
                                color: ColorsPallete.blue10,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: ColorsPallete.green90, width: 2)),
                            child: CircleAvatar()),
                      ),
                      Expanded(child: const Text("Tamby"))
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      )),
    );
  }
}
