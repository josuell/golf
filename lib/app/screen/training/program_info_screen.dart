import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class ProgramInfoScreen extends StatefulWidget {
  const ProgramInfoScreen({super.key});

  @override
  State<ProgramInfoScreen> createState() => _ProgramInfoScreenState();
}

class _ProgramInfoScreenState extends State<ProgramInfoScreen> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 294,
            width: double.maxFinite,
            child: Stack(
                alignment: Alignment.center,
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    AppImageAssets.photo2,
                    fit: BoxFit.cover,
                    height: double.maxFinite,
                    width: double.maxFinite,
                  ),
                  IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        FontAwesomeIcons.play,
                        color: Colors.white,
                        size: 77,
                      )),
                  Positioned(
                      child: Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: CustomBackButton(
                          isTransparent: true,
                        ),
                      ),
                      Expanded(
                          child: Center(
                        child: Text(
                          word.programs,
                          style: textTheme.titleMedium!
                              .copyWith(color: Colors.white),
                        ),
                      ))
                    ],
                  ))
                ]),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      "Bienvenue dans Objectif 90",
                      style: textTheme.titleSmall!
                          .copyWith(fontSize: 24, overflow: TextOverflow.clip),
                    ),
                    Row(
                      children: [],
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
