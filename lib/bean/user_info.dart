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
      id: (json['id'] as num).toInt(),
      username: json['username'] as String,
      email: (json['email'] ?? '') as String,
      token: (json['token'] ?? '') as String,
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