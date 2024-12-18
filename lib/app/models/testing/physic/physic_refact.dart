import 'package:inside_golf_mobile/app/models/testing/home/stats_value_model.dart';

class PhysicRefact{
  String typeTestName;
  double average;
  String? imageUrl;
  List<StatsValueModel> data;

  PhysicRefact({required this.typeTestName,required this.average,required this.data,this.imageUrl});
}