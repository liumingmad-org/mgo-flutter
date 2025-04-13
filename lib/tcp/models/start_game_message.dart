import 'package:mgo_client/tcp/models/room.dart';

class StartGameData {
  final int moveTime;
  final int preTime;
  final int readSecondCount;
  final Room room;

  StartGameData({
    required this.moveTime,
    required this.preTime,
    required this.readSecondCount,
    required this.room,
  });

  factory StartGameData.fromJson(Map<String, dynamic> json) {
    return StartGameData(
      moveTime: json['moveTime'],
      preTime: json['preTime'],
      readSecondCount: json['readSecondCount'],
      room: Room.fromJson(json['room']),
    );
  }
}