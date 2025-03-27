class MyInfo {
  final int id;
  final String username;
  final String email;
  final String token;

  MyInfo({
    required this.id,
    required this.username,
    required this.email,
    required this.token,
  });

  factory MyInfo.fromJson(Map<String, dynamic> json) {
    return MyInfo(
      id: json['id'],
      username: json['username'],
      email: json['email'] ?? '',
      token: json['token'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'token': token,
    };
  }
}