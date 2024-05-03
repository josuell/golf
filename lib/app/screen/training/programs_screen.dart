import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/screen/training/program_screen.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/shader/custom_shader.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class ProgramsScreen extends StatefulWidget {
  const ProgramsScreen({super.key});

  @override
  State<ProgramsScreen> createState() => _ProgramsScreenState();
}

class _ProgramsScreenState extends State<ProgramsScreen> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 55,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            word.programs,
            style: textTheme.titleMedium,
          ),
        ),
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CustomBackButton(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(
                hintText: word.programsHint,
                onChange: (value) {},
                validator: (validator) => null,
                prefixIcon: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                  padding: const EdgeInsets.all(5),
                  height: 38,
                  width: 38,
                  child: SvgPicture.asset(
                    AppIconAssets.searchIcon,
                    fit: BoxFit.contain,
                  ),
                )),
            const SizedBox(
              height: 10,
            ),
            Text(
              word.programsInfo,
              style: textTheme.titleSmall!.copyWith(fontSize: 16),
            ),
            const SizedBox(
              height: 10,
            ),
            Expanded(
              child: GridView.builder(
                  itemCount: 10,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                  ),
                  itemBuilder: (context, index) {
                    // return Image.asset(
                    //   AppImageAssets.photo2,
                    //   fit: BoxFit.cover,
                    // );
                    return Container(
                      height: 300,
                      decoration:
                          BoxDecoration(borderRadius: BorderRadius.circular(8)),
                      child: Stack(
                        children: [
                          CachedNetworkImage(
                            imageUrl: "https://i.pravatar.cc/500",
                            fit: BoxFit.cover,
                            progressIndicatorBuilder:
                                (context, message, progress) {
                              return const CustomShader();
                            },
                            imageBuilder: (context, _) {
                              return Image(
                                image: _,
                                fit: BoxFit.cover,
                              );
                            },
                            errorWidget: (context, url, error) => Image.asset(
                              AppImageAssets.photo,
                              fit: BoxFit.cover,
                              alignment: Alignment.center,
                              height: double.maxFinite,
                              width: double.maxFinite,
                            ),
                          ),
                          Positioned.fill(
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: CustomTextButton(
                                            text: "Button",
                                            onPressed: () {
                                              pushScreenWithNavBar(
                                                  context,
                                                  const ProgramScreen(
                                                    title: "Title",
                                                  ));
                                            }),
                                      ),
                                      const SizedBox(
                                        width: 8,
                                      ),
                                      Container(
                                        height: 40,
                                        width: 40,
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(20)),
                                        child: IconButton(
                                          onPressed: () {},
                                          icon: SvgPicture.asset(
                                            AppIconAssets.eyeIcon,
                                            width: 15,
                                            height: 15,
                                            fit: BoxFit.cover,
                                          ),
                                          color: Colors.white,
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    );
                  }),
            )
          ],
        ),
      ),
    );
  }
}
