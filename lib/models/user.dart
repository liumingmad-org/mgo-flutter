import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart'; // 生成的 JSON 代码

@JsonSerializable()
class User {
    @JsonKey(
    toJson: _filterUserId, // 自定义转换函数
    includeIfNull: false,  // 值为 null 时不序列化
  )
  final int userId;

  final String username;
  final String password;
  final String email;

  static int? _filterUserId(int userId) => userId > 0 ? userId : null;

  User({required this.userId, required this.username, required this.password, required this.email});

  // 反序列化（JSON -> 对象）
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  // 序列化（对象 -> JSON）
  Map<String, dynamic> toJson() => _$UserToJson(this);
}