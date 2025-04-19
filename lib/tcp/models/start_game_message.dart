import 'package:mgo_client/tcp/models/room.dart';

class StartGameData {
  final Room room;

  StartGameData({
    required this.room,
  });

  factory StartGameData.fromJson(Map<String, dynamic> json) {
    return StartGameData(
      room: Room.fromJson(json['room']),
    );
  }
}