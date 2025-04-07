class SignInResponse {
  SignInResponse({
    required this.token,
  });

  final String token;

  factory SignInResponse.fromJson(Map<String, dynamic> json) {
    return SignInResponse(
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return  {};
  }
}