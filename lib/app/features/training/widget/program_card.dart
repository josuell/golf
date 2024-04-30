import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class ProgramCard extends StatefulWidget {
  final String imagePath;

  const ProgramCard({super.key, required this.imagePath});

  @override
  State<ProgramCard> createState() => _ProgramCardState();
}

class _ProgramCardState extends State<ProgramCard> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      // width: MediaQuery.of(context).size.width / 0.5,
      // height: MediaQuery.of(context).size.height / 3.5,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          image: const DecorationImage(
            image: AssetImage('assets/images/golf.png'),
            fit: BoxFit.cover,
          )),
      child: Stack(
        children: [
          Positioned(
              top: 16,
              right: 16,
              child: SvgPicture.asset('assets/icons/lock_badge.svg')),
          Positioned.fill(
              bottom: 10,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('Objectif 90',
                        style: textTheme.titleLarge?.copyWith(
                          color: ColorsPallete.white,
                          fontWeight: FontWeight.w700,
                        )),
                    const SizedBox(
                      height: 8.0,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: CustomTextButton(
                              text: 'Découvrir',
                              onPressed: () {},
                              backgroundColor: ColorsPallete.green60,
                              foregroundColor: ColorsPallete.white,
                            ),
                          ),
                          const SizedBox(
                            width: 8.0,
                          ),
                          Expanded(
                            child: CustomTextButton(
                              hasIcon: true,
                              icon: SvgPicture.asset(widget.imagePath),
                              text: 'Infos',
                              onPressed: () {},
                              backgroundColor: ColorsPallete.white,
                              foregroundColor: ColorsPallete.grey100,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
              // Column(
              //   children: [
              //     Align(
              //       alignment: Alignment.bottomCenter,
              //       child: Text('Objectif 90',
              //           textAlign: TextAlign.center,
              //           style: textTheme.titleLarge?.copyWith(
              //             color: ColorsPallete.white,
              //             fontWeight: FontWeight.w700,
              //           )),
              //     ),
              //     CustomTextButton(
              //       text: 'Découvrir',
              //       onPressed: () {},
              //       backgroundColor: ColorsPallete.green60,
              //       foregroundColor: ColorsPallete.white,
              //     ),
              //     CustomTextButton(
              //       text: 'Infos',
              //       onPressed: () {},
              //       backgroundColor: ColorsPallete.white,
              //       foregroundColor: ColorsPallete.grey100,
              //     ),
              //   ],
              // ),
              )
        ],
      ),
    );
  }
}
