import 'package:json_annotation/json_annotation.dart';

part 'register_request.g.dart'; // 生成的 JSON 代码

@JsonSerializable()
class RegisterRequest {
    @JsonKey(
    toJson: _filterUserId, // 自定义转换函数
    includeIfNull: false,  // 值为 null 时不序列化
  )
  final int userId;

  final String username;
  final String password;
  final String email;

  static int? _filterUserId(int userId) => userId > 0 ? userId : null;

  RegisterRequest({required this.userId, required this.username, required this.password, required this.email});

  // 反序列化（JSON -> 对象）
  factory RegisterRequest.fromJson(Map<String, dynamic> json) => _$RegisterRequestFromJson(json);

  // 序列化（对象 -> JSON）
  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}