import 'package:equatable/equatable.dart';

class ThemePlanModel extends Equatable {
  final int id;
  final String uuid;
  final String title;

  const ThemePlanModel({
    required this.id,
    required this.uuid,
    required this.title,
  });

  factory ThemePlanModel.fromJson(Map<String, dynamic> json) {
    return ThemePlanModel(
      id: json['id'],
      uuid: json['uuid'],
      title: json['title'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'title': title,
    };
  }

  @override
  List<Object> get props => [id, uuid, title];
}
