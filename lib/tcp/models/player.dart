class Player {
  final String id;
  final int level;
  final String name;

  Player({required this.id, required this.level, required this.name});

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['id'],
      level: json['level'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'level': level,
      'name': name,
    };
  }
}