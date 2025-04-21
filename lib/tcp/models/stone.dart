
class Stone {
  final int x;
  final int y;
  final String color;

  Stone({
    required this.x,
    required this.y,
    required this.color,
  });

  @override
  String toString() {
    return 'Stone{x: $x, y: $y, color: $color}';
  }

  factory Stone.fromJson(Map<String, dynamic> json) {
    return Stone(
      x: json['x'],
      y: json['y'],
      color: String.fromCharCode(json['color']),
    );
  }

  toJson() {
    return {
      'x': x,
      'y': y,
      'color': color,
    };
  }

}