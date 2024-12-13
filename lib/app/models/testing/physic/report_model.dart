import 'package:inside_golf_mobile/app/models/testing/physic/test_result_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'report_model.g.dart';
@JsonSerializable()
class ReportModel{
  double average;
  String? imageUrl;
  List<TestResultModel> data;

  ReportModel({required this.average,required this.data,this.imageUrl});

  factory ReportModel.fromJson(Map<String, dynamic> json) => _$ReportModelFromJson(json);

  Map<String, dynamic> toJson()=> _$ReportModelToJson(this);
//
}