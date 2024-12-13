import 'package:json_annotation/json_annotation.dart';

part 'pro_tips.g.dart';

@JsonSerializable()
class ProTips {
  final String imageUrl;
  final String tips;
  final String name;

  ProTips({required this.imageUrl, required this.tips, required this.name});

  factory ProTips.fromJson(Map<String, dynamic> json) => _$ProTipsFromJson(json);

}