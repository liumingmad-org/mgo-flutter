import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomProvider.dart';
import 'package:mgo_client/provider/RoomTimerProvider.dart';
import 'package:mgo_client/tcp/models/board.dart';
import 'package:mgo_client/tcp/models/player.dart';
import 'package:mgo_client/tcp/models/room.dart';
import 'package:mgo_client/widget/game_room_board.dart';
import 'package:mgo_client/widget/game_room_chat.dart';
import 'package:mgo_client/widget/game_room_player_info.dart';
import 'package:provider/provider.dart';

class RoomPage extends StatefulWidget {

  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {

  Future<Room> fetchRoomInfo(BuildContext context) async {
    // 如果是棋手

    // 如果是观众
  //  final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
  //  args['title']
    return await Future.delayed(Duration(milliseconds: 10), () {
      return Room(
        id: '1',
        players: [],
        board: Board(width: 19, height: 19, data: ''),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Room>(
      future: fetchRoomInfo(context),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('错误: ${snapshot.error}'));
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (snapshot.data == null) {
          return const Center(child: Text('No rooms available'));
        }

        return Scaffold(
          appBar: AppBar(title: Text('Room Board')),
          body: Row(
            children: [
              // left
              BoardWidget(),

              // right
              Expanded(
                flex: 35,
                child: Container(
                  child: Column(
                    children: [
                      // player avatar, timer
                      Expanded(flex: 1, child: BoardPlayerInfoWidget()),
                      Divider(
                        height: 20, // 分隔线的总高度，包括上下间距
                        thickness: 2, // 分隔线的厚度
                        indent: 20, // 左侧缩进
                        endIndent: 20, // 右侧缩进
                        color: Colors.grey, // 分隔线颜色
                      ),
                      // chat message
                      Expanded(flex: 1, child: GameRoomChatWidget()),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
