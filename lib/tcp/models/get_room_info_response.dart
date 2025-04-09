class GetRoomInfoResponse {
  GetRoomInfoResponse({
    required this.token,
  });

  final String token;

  factory GetRoomInfoResponse.fromJson(Map<String, dynamic> json) {
    return GetRoomInfoResponse(
      token: json['token'],
    );
  }

}
