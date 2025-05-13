import 'dart:math' as developer;

class ChatMessage {
  final String room_id;
  final String uid;
  final String name;
  final String text;

  ChatMessage({
    required this.room_id,
    required this.uid,
    required this.name, 
    required this.text,
    });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      room_id: json['room_id'],
      uid: json['uid'],
      name: json['name'],
      text: json['text'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'room_id': room_id,
      'uid': uid,
      'name': name,
      'text': text,
    };
  }
}