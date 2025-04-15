class Player {
  final String id;
  final int level;
  final String name;
  final String color;

  Player({required this.id, required this.level, required this.name, required this.color});

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['id'],
      level: json['level'],
      name: json['name'],
      color: json['color'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'level': level,
      'name': name,
      'color': color,
    };
  }
}