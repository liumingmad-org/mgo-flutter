import 'package:json_annotation/json_annotation.dart';

part 'login_request.g.dart'; // 生成的 JSON 代码

@JsonSerializable()
class LoginRequest {
  final String username;
  final String password;

  LoginRequest({
    required this.username,
    required this.password,
  });

  // 反序列化（JSON -> 对象）
  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);

  // 序列化（对象 -> JSON）
  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}