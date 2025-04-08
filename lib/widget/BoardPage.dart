import 'package:flutter/material.dart';
import 'package:mgo_client/widget/game_room_board.dart';
import 'package:mgo_client/widget/game_room_chat.dart';
import 'package:mgo_client/widget/game_room_player_info.dart';

class BoardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Room Board')),
      body: Row(
        children: [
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
  }
}

