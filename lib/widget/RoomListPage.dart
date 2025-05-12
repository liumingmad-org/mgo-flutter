import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomBoardNotifier.dart';
import 'package:mgo_client/provider/RoomTimerNotifier.dart';
import 'package:mgo_client/tcp/models/enter_room_request.dart';
import 'package:mgo_client/tcp/models/room.dart';
import 'package:mgo_client/tcp/models/tcp_request.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/utils/Global.dart';
import 'package:mgo_client/widget/RoomPage.dart';
import 'package:provider/provider.dart';

class RoomListPage extends StatelessWidget {
  const RoomListPage({super.key});

  Future<List<Room>> fetchRoomList() async {
    final response = await TCPService()
        .getRoomList(
          TCPRequest(
            action: 'get_room_list',
            // token: Global.tcpToken
          ),
        )
        .then((response) {
          log(response.message);
          log(response.data.toString());
          return response;
        });
    return response.data ?? [];
  }

  void onTapItem(BuildContext context, Room room) async {
    await TCPService()
        .enterRoom(
          TCPRequest(
            action: 'enter_room',
            // token: Global.tcpToken,
            data: EnterRoomRequest(room_id: room.id),
          ),
        )
        .then((resp) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RoomPage(),
                  // (context) => MultiProvider(
                  //   providers: [
                  //     ChangeNotifierProvider(
                  //       create: (context) => RoomBoardNotifier(),
                  //     ),
                  //     // ChangeNotifierProvider(
                  //     //   create: (context) => RoomTimerNotifier(),
                  //     // ),
                  //   ],
                  //   child: RoomPage(),
                  // ),
              settings: RouteSettings(arguments: {
                'room_id': room.id,
                'guest': true,
                }),
            ),
          );
        });
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Room>>(
      future: fetchRoomList(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('错误: ${snapshot.error}'));
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (snapshot.data == null || snapshot.data!.isEmpty) {
          return const Center(child: Text('No rooms available'));
        }

        return ListView.builder(
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            final room = snapshot.data![index];
            return ListTile(
              title: Text(room.id.toString()),
              subtitle: Text('${room.players.length} players'),
              leading: CircleAvatar(child: Text('${room.id}')),
              onTap: () {
                onTapItem(context, room);
              },
            );
          },
        );
      },
    );
  }
}
