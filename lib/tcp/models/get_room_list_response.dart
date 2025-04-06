import 'package:mgo_client/tcp/models/room.dart';

class GetRoomListResponse {
  // {"code":200,"data":[{"id":"22_1743839807817","players":[]}],"message":"get_room_list success"}
  final List<Room> data;

  GetRoomListResponse({
    required this.data,
  });

  // factory GetRoomListResponse.fromJson(Map<String, dynamic> json) {
  //   return GetRoomListResponse(
  //     data: (json['data'] as List<dynamic>).map((item) => Room.fromJson(item)).to
  //   )
  // }

}