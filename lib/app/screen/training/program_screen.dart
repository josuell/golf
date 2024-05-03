import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/screen/training/program_info_screen.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class ProgramScreen extends StatefulWidget {
  final String title;
  const ProgramScreen({super.key, required this.title});

  @override
  State<ProgramScreen> createState() => _ProgramScreenState();
}

class _ProgramScreenState extends State<ProgramScreen> {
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
            widget.title,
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
              word.programTextZone,
              style: textTheme.titleSmall!.copyWith(fontSize: 16),
            ),
            const SizedBox(
              height: 10,
            ),
            Expanded(
              child: ListView.builder(
                  itemCount: 3,
                  itemBuilder: ((context, index) {
                    return GestureDetector(
                      onTap: () {
                        pushScreenWithNavBar(
                            context, const ProgramInfoScreen());
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        height: 162,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: const CustomCachedImage(
                            imageUrl: "https://i.pravatar.cc/500",
                          ),
                        ),
                      ),
                    );
                  })),
            )
          ],
        ),
      ),
    );
  }
}
