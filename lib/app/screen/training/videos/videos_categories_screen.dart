import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/videos_provider.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_category_model.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class VideosCategoriesScreen extends StatefulWidget {
  final Function(VideoCategoryModel value) onElementPressed;
  final ElementData Function(VideoCategoryModel value) onCreatingElement;
  final Future<List<VideoCategoryModel>> Function(bool refetch) onRefresh;
  final String appBarTitle;
  final Function(String value)? onSearching;
  const VideosCategoriesScreen({
    super.key,
    required this.onRefresh,
    required this.onElementPressed,
    required this.appBarTitle,
    required this.onCreatingElement,
    this.onSearching,
  });

  @override
  State<VideosCategoriesScreen> createState() => _VideosCategoriesScreenState();
}

class _VideosCategoriesScreenState extends State<VideosCategoriesScreen> {
  bool onError = false;
  List<VideoCategoryModel>? data;
  List<VideoCategoryModel> defaultData = [];

  _getData({bool refetch = false}) async {
    setState(() {
      onError = false;
    });
    try {
      defaultData = await widget.onRefresh(refetch);
    } catch (error) {
      print(error);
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
    return Consumer<VideosProvider>(builder: (context, provider, child) {
      SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
        if (onError) {
          showDialog(
              context: context,
              builder: (_) => MessageDialog(
                    text: word.errorOnLoadingPrograms,
                    dialogType: DialogType.error,
                    primaryButtonText: word.yes,
                    primaryButtonColor: ColorsPallete.green60,
                    secondaryButtonText: word.no,
                    autoCloseOnSencondButtonClicked: true,
                    primaryButtonAction: () {
                      _getData();
                    },
                  ));
        }
      });
      return LoaderWrapper(
        isLoading: provider.onLoading,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                CustomAppBar(
                  title: widget.appBarTitle[0].toUpperCase() +
                      widget.appBarTitle.substring(1).toLowerCase(),
                ),
                const SizedBox(
                  height: 16,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        CustomTextField(
                            hintText: word.programsHint,
                            onChange: (value) {
                              if (widget.onSearching != null) {
                                if (value.isEmpty) {
                                  setState(() {
                                    data = null;
                                  });
                                } else {
                                  widget.onSearching!(value);
                                }
                              }
                            },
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
                          child: RefreshIndicator(
                            onRefresh: () async {
                              _getData(refetch: true);
                            },
                            color: Colors.white,
                            backgroundColor: ColorsPallete.green60,
                            displacement: 0,
                            edgeOffset: 10,
                            child: ListView.builder(
                                itemCount: data?.length ?? defaultData.length,
                                itemBuilder: ((context, index) {
                                  var element =
                                      data?[index] ?? defaultData[index];
                                  var elementData =
                                      widget.onCreatingElement(element);
                                  return GestureDetector(
                                    onTap: () {
                                      widget.onElementPressed(element);
                                    },
                                    child: Container(
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 8),
                                        height: 162,
                                        child: Stack(
                                          fit: StackFit.expand,
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              child: CustomCachedImage(
                                                imageUrl: elementData.imageUrl,
                                              ),
                                            ),
                                            elementData.title
                                          ],
                                        )),
                                  );
                                })),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class ElementData {
  final String imageUrl;
  final Widget title;

  ElementData({
    required this.imageUrl,
    required this.title,
  });
}
