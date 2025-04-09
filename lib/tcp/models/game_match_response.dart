// {"code":200,"data":[{"waiting_seconds":30}],"message":"success, please waitting 30s"}

class GameMatchResponse {
  GameMatchResponse({
    required this.waiting_seconds,
  });

  final int waiting_seconds;
  factory GameMatchResponse.fromJson(Map<String, dynamic> json) {
    return GameMatchResponse(
      waiting_seconds: json['waiting_seconds'],
    );
  }

}
