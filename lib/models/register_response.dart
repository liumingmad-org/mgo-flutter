// 文件路径: /Users/mingliu/_work/mgo/mgo_client/lib/models/register_response.dart

class RegisterResponse {
  String? _password;
  String? _email;
  String? _username;

  // 构造函数
  RegisterResponse({String? password, String? email, String? username})
      : _password = password,
        _email = email,
        _username = username;

  // Getter 和 Setter 方法
  String? get password => _password;
  set password(String? value) => _password = value;

  String? get email => _email;
  set email(String? value) => _email = value;

  String? get username => _username;
  set username(String? value) => _username = value;

  // toJson 方法
  Map<String, dynamic> toJson() {
    return {
      'password': _password,
      'email': _email,
      'username': _username,
    };
  }

  // fromJson 方法
  static RegisterResponse fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      password: json['password'] as String?,
      email: json['email'] as String?,
      username: json['username'] as String?,
    );
  }
}