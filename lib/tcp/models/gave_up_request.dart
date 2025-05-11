class GaveUpRequest {
  GaveUpRequest(
    {
      required this.room_id,
    });

  final String room_id;

  Map<String, dynamic> toJson() {
    return {'room_id': room_id };
  }
}
