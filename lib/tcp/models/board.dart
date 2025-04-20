import 'package:mgo_client/tcp/models/node.dart';

class Board {
  final int width;
  final int height;
  final String data;
  final Node tree;

  Board({
    required this.width,
    required this.height,
    required this.data,
    required this.tree,
  });

  // 反序列化：从 JSON Map 到对象
  factory Board.fromJson(Map<String, dynamic> json) {
    return Board(
      width: json['width'] as int,
      height: json['height'] as int,
      data: json['data'] as String,
      tree: Node.fromJson(json['tree'] as Map<String, dynamic>),
    );
  }
}