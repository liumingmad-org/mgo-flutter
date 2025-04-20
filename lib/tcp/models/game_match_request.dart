class GameMatchRequest {
  GameMatchRequest({required this.level, required this.preTime, required this.readSecondCount, required this.moveTime});

  final int level;
  final int preTime;
  final int readSecondCount;
  final int moveTime;

  Map<String, dynamic> toJson() {
    return {
      'level': level,
      'preTime': preTime,
      'readSecondCount': readSecondCount,
      'moveTime': moveTime,
    };
  }
}
