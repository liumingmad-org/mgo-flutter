class GameMatchRequest {
  GameMatchRequest({required this.level});

  final int level;

  Map<String, dynamic> toJson() {
    return {'level': level};
  }
}
