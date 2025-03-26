
class LoginResponse {
  String? _token;

  // 构造函数
  LoginResponse({String? token})
      : _token = token;

  // Getter 和 Setter 方法
  String? get token => _token;
  set token(String? value) => _token = value;

  // toJson 方法
  Map<String, dynamic> toJson() {
    return {
      'token': _token,
    };
  }

  // fromJson 方法
  static LoginResponse fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'] as String?,
    );
  }
}