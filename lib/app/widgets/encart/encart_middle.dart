import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class EncartMiddle extends StatefulWidget {
  final String name;
  final List<String>? infoList;
  final void Function()? onPressed;
  final String imageUrl;

  const EncartMiddle({
    super.key,
    required this.name,
    this.infoList,
    this.onPressed,
    required this.imageUrl,
  });

  @override
  State<EncartMiddle> createState() => _EncartMiddleState();
}

class _EncartMiddleState extends State<EncartMiddle> {
  bool showInfo = false;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Stack(
      fit: StackFit.expand,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: CustomCachedImage(
            imageUrl: widget.imageUrl,
          ),
        ),
        Positioned.fill(
            child: AnimatedOpacity(
          opacity: showInfo ? 1 : 0,
          duration: const Duration(milliseconds: 200),
          child: Container(
            decoration: BoxDecoration(
                color: ColorsPallete.blue80.withOpacity(.6),
                borderRadius: BorderRadius.circular(16)),
          ),
        )),
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Visibility(
                    visible: showInfo,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: widget.infoList!.isEmpty
                            ? [
                                Text(
                                  "·\t\t ${AppLocalizations.of(context)!.noDescription}",
                                  style: textTheme.displayMedium!.copyWith(
                                    color: ColorsPallete.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ]
                            : List.generate(
                                widget.infoList!.length,
                                (index) => Text(
                                  widget.infoList![index],
                                  textAlign: TextAlign.start,
                                  style: textTheme.displayMedium!.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextButton(
                        text: widget.name,
                        textStyle:
                            textTheme.displaySmall!.copyWith(fontSize: 11),
                        onPressed: () {
                          if (widget.onPressed != null) {
                            widget.onPressed!();
                          }
                        },
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20)),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            showInfo = !showInfo;
                          });
                        },
                        icon: Image.asset(
                          showInfo
                              ? AppIconAssets.eyeSlashIcon
                              : AppIconAssets.eyeIcon,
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
    );
  }
}
