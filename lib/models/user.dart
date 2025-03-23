import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart'; // 生成的 JSON 代码

@JsonSerializable()
class User {
  final int id;
  final String name;
  final String password;
  final String email;

  User({required this.id, required this.name, required this.password, required this.email});

  // 反序列化（JSON -> 对象）
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  // 序列化（对象 -> JSON）
  Map<String, dynamic> toJson() => _$UserToJson(this);
}