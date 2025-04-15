import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomProvider.dart';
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
          TCPRequest(action: 'get_room_list', token: Global.tcpToken),
        )
        .then((response) {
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
                log("Tapped on room ID: ${room.id}");
                // Navigator.pushNamed(context, '/board_page');
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => MultiProvider(
                          providers: [
                            ChangeNotifierProvider(
                              create: (_) => RoomProvider(room),
                            ),
                          ],
                          child: RoomPage(),
                        ),
                    settings: RouteSettings(
                      arguments: {'id': room.id},
                    ),
                  ),
                );
                // Navigator.pushNamed(context, '/sign_up_page');
              },
            );
          },
        );
      },
    );
  }
}
