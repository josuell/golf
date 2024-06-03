import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class ListVideosScreen<T> extends StatefulWidget {
  final List<T> Function() onRefresh;
  const ListVideosScreen({
    super.key,
    required this.onRefresh,
  });

  @override
  State<ListVideosScreen<T>> createState() => _ListVideosScreenState<T>();
}

class _ListVideosScreenState<T> extends State<ListVideosScreen<T>> {
  bool onError = false;
  List<T>? data;
  List<T> defaultData = [];

  _getData() {
    setState(() {
      onError = false;
    });
    try {
      defaultData = widget.onRefresh();
    } catch (error) {
      setState(() {
        onError = true;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      _getData();
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(title: word.top10),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    CustomTextField(
                        hintText: word.programsHint,
                        onChange: (value) {},
                        validator: (validator) => null,
                        prefixIcon: Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 5),
                          padding: const EdgeInsets.all(5),
                          height: 38,
                          width: 38,
                          child: SvgPicture.asset(
                            AppIconAssets.searchIcon,
                            fit: BoxFit.contain,
                          ),
                        )),
                    const SizedBox(
                      height: 16,
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: data?.length ?? defaultData.length,
                        itemBuilder: (_, index) {
                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 180,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: const VideoWidget(
                                      videoId: "",
                                      defaultImageUrl: "",
                                      canDisplayToFullScreen: true,
                                      isLocked: false,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        "titre vidéos",
                                        overflow: TextOverflow.clip,
                                        style:
                                            textTheme.displayMedium!.copyWith(
                                          color: ColorsPallete.blue80,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    SvgPicture.asset(
                                      AppIconAssets.browserIcon,
                                      height: 15,
                                      width: 17,
                                      fit: BoxFit.cover,
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(
                                      "27:30 min",
                                      style: textTheme.displayLarge!.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: IconTextButton(
                                        height: 26,
                                        backgroundColor: Colors.transparent,
                                        iconHeight: 16,
                                        icon: const Icon(
                                          FontAwesomeIcons.plus,
                                          color: ColorsPallete.green60,
                                          size: 16,
                                        ),
                                        isUpperCase: false,
                                        isExpanded: false,
                                        textAlign: TextAlign.start,
                                        foregroundColor: ColorsPallete.grey70,
                                        alignment: MainAxisAlignment.start,
                                        text: word.addToMyPlan,
                                        style: textTheme.displaySmall!.copyWith(
                                            fontSize: MediaQuery.sizeOf(context)
                                                    .width /
                                                25),
                                        onPressed: () {},
                                        padding: EdgeInsets.zero,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                    Expanded(
                                      child: IconTextButton(
                                        height: 26,
                                        iconHeight: 16,
                                        icon: SvgPicture.asset(
                                          AppIconAssets.starIcon3,
                                          fit: BoxFit.cover,
                                        ),
                                        padding: EdgeInsets.zero,
                                        isUpperCase: false,
                                        isExpanded: false,
                                        textAlign: TextAlign.start,
                                        alignment: MainAxisAlignment.end,
                                        text: word.addToFavorites,
                                        foregroundColor: ColorsPallete.grey70,
                                        fontWeight: FontWeight.normal,
                                        style: textTheme.displaySmall!.copyWith(
                                            fontSize: MediaQuery.sizeOf(context)
                                                    .width /
                                                25),
                                        backgroundColor: Colors.transparent,
                                        onPressed: () {},
                                      ),
                                    )
                                  ],
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
