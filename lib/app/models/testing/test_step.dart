class TestStep {
  final String title;
  String? selectedValue;
  String? selectedValue2;
  double percentage;
  final List<String> dropDownList;
  List<String> dropDownList2;

  TestStep({required this.title,required this.dropDownList,
    this.dropDownList2 = const [],
    this.selectedValue,
    this.selectedValue2,
    this.percentage = 0});

  void setPercentage() {
    if(dropDownList2.isNotEmpty){
      int firstValue = dropDownList.indexOf(selectedValue!)*10;
      int secondValue = dropDownList2.indexOf(selectedValue!)*10;
      percentage = (firstValue+secondValue)/2;
    }
    else{
      int index = dropDownList.indexOf(selectedValue!);
      percentage = index * 10;
    }
  }

  String getPercentageString() => percentage.toInt().toString();
}
