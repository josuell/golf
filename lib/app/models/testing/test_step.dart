class TestStep {
  final String title;
  String? selectedValue;
  String? selectedValue2;
  double percentage;
  double percentage2;
  final List<String> dropDownList;
  List<String> dropDownList2;

  TestStep({required this.title,required this.dropDownList,
    this.dropDownList2 = const [],
    this.selectedValue,
    this.selectedValue2,
    this.percentage = 0,
    this.percentage2 = 0});

  void setPercentage() {
    int index = dropDownList.indexOf(selectedValue!);
    percentage = index * 10;
  }

  void setPercentage2() {
    int index = dropDownList2.indexOf(selectedValue2!);
    percentage2 = index * 10;
  }

  String getPercentageString() => percentage.toInt().toString();
  String getPercentageString2() => percentage2.toInt().toString();
}
