import 'package:mgo_client/tcp/models/stone.dart';

class Node {
  final Stone stone;
  final List<Node> children;

  Node({required this.stone, required this.children});

  factory Node.fromJson(Map<String, dynamic> json) {
    return Node(
      stone: Stone.fromJson(json['stone']),
      children: (json['children'] as List)
          .map((e) => Node.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stone': stone.toJson(),
      'children': children.map((e) => e.toJson()).toList(),
    };
  }
}
