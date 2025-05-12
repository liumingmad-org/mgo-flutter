import 'dart:math' as developer;

class ChatMessage {
  final String uid;
  final String name;
  final String text;

  ChatMessage({
    required this.uid,
    required this.name, 
    required this.text,
    });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      uid: json['uid'],
      name: json['name'],
      text: json['text'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'name': name,
      'text': text,
    };
  }
}