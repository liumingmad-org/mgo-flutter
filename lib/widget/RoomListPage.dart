import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/models/room.dart';
import 'package:mgo_client/tcp/models/tcp_request.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/utils/Global.dart';

class RoomListPage extends StatelessWidget {
  const RoomListPage({super.key});

  Future<List<Room>> fetchRoomList() async {
    final response = await TCPService().getRoomList(
      TCPRequest(
        action: 'get_room_list',
        token: Global.tcpToken,
        )
    ).then((response){
      log(response.message);
      log(response.data.toString());
      return response;
    });
    return response.data ?? [];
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

        return ListView.builder(
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(snapshot.data![index].id),
              subtitle: Text(snapshot.data![index].players.length.toString()),
              leading: CircleAvatar(child: Text('${snapshot.data![index].id}')),
            );
          },
        );
      },
    );
  }
}
