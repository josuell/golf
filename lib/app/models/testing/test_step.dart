class TestStep {
  final String title;
  String? selectedValue;
  String? selectedValue2;
  double score;
  double? percentage;
  final List<String> dropDownList;
  List<String> dropDownList2;

  TestStep({required this.title,required this.dropDownList,
    this.dropDownList2 = const [],
    this.score = 0,
    this.percentage = 0,
  }){
    selectedValue = dropDownList.first;
    if(dropDownList2.isNotEmpty) {
      selectedValue2 = dropDownList2.first;
    }
  }

  void setPercentage() {
    if(dropDownList2.isNotEmpty){
      int firstValue = dropDownList.indexOf(selectedValue!)*10;
      int secondValue = dropDownList2.indexOf(selectedValue!)*10;
      score = (firstValue+secondValue)/2;
      percentage = score/100;
    }
    else{
      int index = dropDownList.indexOf(selectedValue!);
      score = index * 10;
      percentage = score/100;
    }
  }

  String getPercentageString() => score.toInt().toString();
}
