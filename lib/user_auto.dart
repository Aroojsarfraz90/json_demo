import 'package:json_annotation/json_annotation.dart';

part 'user_auto.g.dart';

@JsonSerializable()
class UserAuto {
  final int id;
  final String name;
  final String email;

  UserAuto({required this.id, required this.name, required this.email});

  // JSON → Dart
  factory UserAuto.fromJson(Map<String, dynamic> json) =>
      _$UserAutoFromJson(json);

  // Dart → JSON
  Map<String, dynamic> toJson() => _$UserAutoToJson(this);
}
