class MoveTimeoutMessage {
  final String room_id;
  final String player_id;


  MoveTimeoutMessage({
    required this.room_id,
    required this.player_id,
  });

  factory MoveTimeoutMessage.fromJson(Map<String, dynamic> json) {
        return MoveTimeoutMessage(
          room_id: json['room_id'],
          player_id: json['player_id'],
        );
  }
}