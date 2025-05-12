class SignInResquest {
  SignInResquest({required this.token, required this.tcpToken});

  final String tcpToken;
  final String token;

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'tcpToken': tcpToken,
    };
  }
}
