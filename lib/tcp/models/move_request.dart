import 'package:mgo_client/tcp/models/stone.dart';

class MoveRequest {
  MoveRequest({required this.room_id, required this.stone});

  final String room_id;
  final Stone stone;

  Map<String, dynamic> toJson() {
    return {
      'room_id': room_id,
      'stone': stone.toJson()
      };
  }
}
