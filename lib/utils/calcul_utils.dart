class CalculUtils {
  static double? calculateAverageHCP(List<double?> hcpList) {
    List totalList = hcpList.where((element) => element != null).toList();
    if (totalList.isNotEmpty) {
      double totalHCP = hcpList.where((element) => element != null).reduce((a, b) => a! + b!)!;
      double average = totalHCP / hcpList.where((element) => element != null).length;
      return average;
    }
    return null;
  }

  static double? changeHCPtoPercent(double? hcp) {
    if (hcp != null) {
      const double negativeValue = -1.639;
      const double positiveValue = 88.527;
      double percent = (negativeValue * hcp) + positiveValue;
      return percent;
    }
    return null;
  }
}
