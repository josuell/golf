import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/testing/models/percent_testing_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/image_home_total_score.dart';
import 'package:inside_golf_mobile/app/widgets/progress/custom_circular_progress.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeHeaderPage extends StatefulWidget {
  final Widget thumbnail;
  final List<PercentTestingModel> percentValue;
  final String title;
  final double? value;
  final String index;
  const HomeHeaderPage({
    super.key,
    required this.thumbnail,
    required this.percentValue,
    required this.title,
    required this.value,
    required this.index,
  });

  @override
  State<HomeHeaderPage> createState() => _HomeHeaderPageState();
}

class _HomeHeaderPageState extends State<HomeHeaderPage> {
  List<List<PercentTestingModel>> pages = [];
  int pageIndex = 0;

  void paginateList() {
    for (int i = 0; i < widget.percentValue.length; i += 4) {
      pages.add(
        widget.percentValue.sublist(i, i + 4 > widget.percentValue.length ? widget.percentValue.length : i + 4),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    paginateList();
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    double availableWidth = MediaQuery.of(context).size.width * 0.4; // Adjust based on layout needs
    double itemSize = availableWidth / 3.5;

    return Container(
      color: ColorsPallete.blue80,
      height: MediaQuery.of(context).size.height / 3.95,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    itemCount: pages.length,
                    padEnds: false,
                    onPageChanged: (value) {
                      setState(() {
                        pageIndex = value;
                      });
                    },
                    itemBuilder: (context, pageIndex) {
                      return GridView.builder(
                        itemCount: pages[pageIndex].length,
                        padding: EdgeInsets.zero,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                        ),
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, gridIndex) {
                          PercentTestingModel model = pages[pageIndex][gridIndex];
                          return CustomCircularProgress(
                            labelValue: model.value == null ? "-" : model.value!.toStringAsFixed(1),
                            radius: itemSize,
                            percent: model.percent != null ? model.percent! / 100 : 0,
                            labelIndicator: model.label,
                            labelValueStyle: textTheme.titleLarge!.copyWith(
                              fontSize: 23,
                              color: Colors.white,
                            ),
                            labelIndicatorStyle: textTheme.displaySmall!.copyWith(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.bold
                            ),
                            color: model.color,
                            backgroundColor: ColorsPallete.blue50,
                            lineWidth: 10,
                          );
                        },
                      );
                    },
                  ),
                ),
                Visibility(
                  visible: pages.length > 1,
                  child: SizedBox(
                    height: 0,
                    child: AnimatedSmoothIndicator(
                      activeIndex: pageIndex,
                      count: pages.length,
                      effect: const WormEffect(
                        dotHeight: 10,
                        dotWidth: 10,
                        dotColor: ColorsPallete.blue50,
                        activeDotColor: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            flex: 2,
            child: ImageHomeTotalScore(
              thumbnail: widget.thumbnail,
              title: widget.title,
              value: widget.value,
              indexValue: widget.index,
            ),
          ),
        ],
      ),
    );
  }
}
