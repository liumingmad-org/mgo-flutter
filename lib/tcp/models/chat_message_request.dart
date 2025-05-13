class ChatMessageRequest {
  ChatMessageRequest(
    {
      required this.room_id,
      required this.text,
    });

  final String room_id;
  final String text;

  Map<String, dynamic> toJson() {
    return {
      'room_id': room_id, 
      'text': text, 
    };
  }
}
