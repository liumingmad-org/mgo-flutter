import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomBoardNotifier.dart';
import 'package:mgo_client/provider/RoomTimerNotifier.dart';
import 'package:mgo_client/tcp/models/exit_room_request.dart';
import 'package:mgo_client/tcp/models/get_room_info_resquest.dart';
import 'package:mgo_client/tcp/models/room.dart';
import 'package:mgo_client/tcp/models/tcp_request.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/utils/Global.dart';
import 'package:mgo_client/widget/child/ToastUtils.dart';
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
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
    if (args['guest']) {
      // 如果是观众
    } else {
      // 如果是棋手
    }

    String roomId = args['room_id'];
    final response = await TCPService().getRoomInfo(
      TCPRequest(
        action: 'get_room_info',
        token: Global.tcpToken,
        data: GetRoomInfoResquest(room_id: roomId),
      ),
    );
    // .then((response) {
    //   return response;
    // });
    return response.data as Room;
  }

  void onBackPressed(BuildContext context, String roomId) async {
    Navigator.pop(context);
    await TCPService()
        .exitRoom(
          TCPRequest(
            action: 'exit_room',
            token: Global.tcpToken,
            data: ExitRoomRequest(room_id: roomId),
          ),
        )
        .then((resp) {
          developer.log("exit room: ${resp.message}");
        });
  }

  void onGiveUp() {
    ToastUtils.showMacOSToast(context, "on give up");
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
          appBar: AppBar(
            title: Text('Room Board'),
            leading: IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                onBackPressed(context, snapshot.data!.id);
              },
            ),
          ),
          body: Row(
            children: [
              // left
              Expanded(
                flex: 65,
                child: Container(
                  child: Column(
                    children: [
                      Expanded(
                        flex: 9,
                        child: ChangeNotifierProvider(
                          create:
                              (_) => RoomBoardNotifier(context, snapshot.data!),
                          child: BoardWidget(),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Row(
                          children: [
                            SizedBox(width: 10.0),
                            TextButton(
                              onPressed: onGiveUp,
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(Colors.blueGrey),
                              ),
                              child: Text("认输", style: TextStyle(color: Colors.white)),
                            ),

                            SizedBox(width: 20.0),
                            TextButton(
                              onPressed: onGiveUp,
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(Colors.blueGrey),
                              ),
                              child: Text("申请数子", style: TextStyle(color: Colors.white)),
                            ),

                            SizedBox(width: 20.0),
                            TextButton(
                              onPressed: onGiveUp,
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(Colors.blueGrey),
                              ),
                              child: Text("形式判断", style: TextStyle(color: Colors.white)),
                            ),

                            SizedBox(width: 20.0),
                            TextButton(
                              onPressed: onGiveUp,
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(Colors.blueGrey),
                              ),
                              child: Text("悔棋", style: TextStyle(color: Colors.white)),
                            ),

                            SizedBox(width: 20.0),
                            TextButton(
                              onPressed: onGiveUp,
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(Colors.blueGrey),
                              ),
                              child: Text("停一手", style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // right
              Expanded(
                flex: 35,
                child: Container(
                  child: Column(
                    children: [
                      // player avatar, timer
                      Expanded(
                        flex: 1,
                        child: ChangeNotifierProvider(
                          create:
                              (_) => RoomTimerNotifier(context, snapshot.data!),
                          child: BoardPlayerInfoWidget(),
                        ),
                      ),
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
