// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'performance_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PerformanceData _$PerformanceDataFromJson(Map<String, dynamic> json) =>
    PerformanceData(
      categories: (json['categories'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, ReportModel.fromJson(e as Map<String, dynamic>)),
      ),
    );

Map<String, dynamic> _$PerformanceDataToJson(PerformanceData instance) =>
    <String, dynamic>{
      'categories': instance.categories,
    };
