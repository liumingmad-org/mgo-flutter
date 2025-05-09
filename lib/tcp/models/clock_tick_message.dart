class RClock {
  final int preTime;
  final int readSecondCount;
  final int moveTime;

  RClock({
    required this.preTime,
    required this.readSecondCount,
    required this.moveTime,
  });

  factory RClock.fromJson(Map<String, dynamic> json) {
    return RClock(
      preTime: json['preTime'],
      readSecondCount: json['readSecondCount'],
      moveTime: json['moveTime'],
    );
  }
}

class ClockTickMessage {
  final String room_id;
  final RClock b_clock;
  final RClock w_clock;

  ClockTickMessage({
    required this.room_id,
    required this.b_clock,
    required this.w_clock,
  });

  factory ClockTickMessage.fromJson(Map<String, dynamic> json) {
        return ClockTickMessage(
          room_id: json['room_id'],
          b_clock: RClock.fromJson(json['b_clock']),
          w_clock: RClock.fromJson(json['w_clock']),
        );
  }
}