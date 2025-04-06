class Room {
  final int id;
  final String title;
  final String body;

  Room({required this.id, required this.title, required this.body});

  factory Room.fromJson(Map<String, dynamic> json) {
    return Room(id: json['id'], title: json['title'], body: json['body']);
  }
}
