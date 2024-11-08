import 'package:flutter/material.dart';

class CustomChartWidget extends StatelessWidget {
  // Data for each bar in the chart - one value per bar
  final List<double> chartData = [12, 5, 17, 5, 28, 5, 15, 5];

  // Reference values for the y-axis
  final List<double> referenceValues = [0, 5, 10, 15, 20, 25, 30];
  final double containerHeight = 300; // Overall chart height

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              height: containerHeight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: referenceValues.reversed.map((value) {
                  return Text(
                    value.toString(),
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              height: containerHeight,
              width: constraints.maxWidth,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: chartData.length,
                shrinkWrap: true,
                physics: const AlwaysScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  double value = chartData[index];
                  double barHeight = (value / referenceValues.last) * containerHeight;
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Stack(
                                alignment: Alignment.bottomCenter,
                                children: [
                                  Container(
                                    width: 20,
                                    height: double.maxFinite,
                                    decoration: BoxDecoration(
                                      color: Colors.blue.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  // Purple bar positioned according to the value
                                  Positioned(
                                    bottom: barHeight - 35,
                                    child: Container(
                                      height: 35,
                                      width: 20,
                                      decoration: BoxDecoration(
                                        color: Colors.purple,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '${value.toString()} m',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.purple.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                        ((index + 1) == chartData.length)
                            ? const SizedBox(
                                width: 25,
                              )
                            : Container()
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      );
    });
  }
}
