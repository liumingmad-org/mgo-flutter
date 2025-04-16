import 'dart:async';
import 'dart:developer';
import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomProvider.dart';
import 'package:mgo_client/provider/RoomTimerProvider.dart';
import 'package:mgo_client/tcp/models/game_match_request.dart';
import 'package:mgo_client/tcp/models/tcp_request.dart';
import 'package:mgo_client/tcp/server_push_handler.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/utils/Global.dart';
import 'package:mgo_client/widget/RoomPage.dart';
import 'package:provider/provider.dart';

class GameMatchPage extends StatelessWidget {
  const GameMatchPage({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          GameMatchItemWidget(
            index: 0,
            title: '1分钟场',
            subTitle: '20秒3次',
            playerCount: 100,
          ),
          GameMatchItemWidget(
            index: 1,
            title: '5分钟场',
            subTitle: '30秒3次',
            playerCount: 100,
          ),
          GameMatchItemWidget(
            index: 2,
            title: '20分钟场',
            subTitle: '60秒3次',
            playerCount: 100,
          ),
        ],
      ),
    );
  }
}

class GameMatchItemWidget extends StatefulWidget {
  final int index;
  final String title;
  final String subTitle;
  final int playerCount;

  const GameMatchItemWidget({
    super.key,
    required this.index,
    required this.title,
    required this.subTitle,
    required this.playerCount,
  });

  @override
  State<GameMatchItemWidget> createState() => _GameMatchItemWidgetState();
}

class _GameMatchItemWidgetState extends State<GameMatchItemWidget> {
  Timer? _timer;
  late ValueNotifier<int> _waitingNotifier;

  @override
  void dispose() {
    _timer?.cancel(); // 防止内存泄漏
    super.dispose();
  }

  void onGameMatch(BuildContext context) {
    TCPService()
        .sendGameMatch(
          TCPRequest<GameMatchRequest>(
            action: 'match_player',
            token: Global.tcpToken,
            data: GameMatchRequest(level: widget.index),
          ),
        )
        .then((response) {
          if (response.code == 200) {
            _waitingNotifier = ValueNotifier(response.data!.waiting_seconds);
            _showMyDialog(context);
            _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
              setState(() => _waitingNotifier.value--);
              if (mounted && _waitingNotifier.value <= 0) {
                onCancelMatch();
              }
            });
          }
        })
        .then((resp) {
          ServerPushHandler handler = TCPService().getServerPushHandler();
          // 添加监听，等待服务器匹配成功后，接收start_game事件
          handler.addMessageListener(
            PushMessageListener(
              onStartGame: (msg) {

                developer.log("PushListener onStartGame");
                _timer?.cancel();
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => MultiProvider(
                          providers: [
                            ChangeNotifierProvider(create: (context) => RoomProvider(msg.data!.room)),
                            ChangeNotifierProvider(create: (context) => RoomTimerProvider(msg.data!.room)),
                          ],
                          child: RoomPage(),
                        ),
                    settings: RouteSettings(
                      arguments: {'room_id': msg.data?.room.id},
                    ),
                  ),
                );

                TCPService().getServerPushHandler().updateClientState(
                  ServerPushHandler.CLIENT_STATE_WAITTING_MOVE_OPPONENT,
                );
              },
            ),
          );
          handler.updateClientState(
            ServerPushHandler.CLIENT_STATE_WAITTING_MATCH,
          );
          developer.log("add listener");
        });
  }

  void onCancelMatch() {
    // TODO: send cancel match request
    _timer?.cancel();
    Navigator.pop(context);
    TCPService().getServerPushHandler().updateClientState(
      ServerPushHandler.CLIENT_STATE_IDLE,
    );
  }

  Future<void> _showMyDialog(BuildContext context) async {
    return showDialog(
      context: context,
      barrierDismissible: false, // 禁止点击背景关闭[4](@ref)
      builder:
          (context) => ValueListenableBuilder(
            valueListenable: _waitingNotifier,
            builder: (context, value, _) {
              return AlertDialog(
                // title: const Text('确认操作'),
                content: Text('正在匹配对手, 请耐心等待$value秒'),
                actions: [
                  TextButton(
                    onPressed: () {
                      onCancelMatch();
                    }, // 隐藏对话框[2](@ref)
                    child: const Text('取消'),
                  ),
                  // TextButton(
                  //   onPressed: () {
                  //     // 执行操作后关闭对话框
                  //     Navigator.pop(context);
                  //     ScaffoldMessenger.of(context).showSnackBar(
                  //       const SnackBar(content: Text('操作已执行'))
                  //     );
                  //   },
                  //   child: const Text('确定'),
                  // ),
                ],
              );
            },
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onGameMatch(context),
      child: Container(
        color: Colors.grey.shade400,
        height: 70,
        margin: EdgeInsets.only(top: 10.0, bottom: 10.0),
        child: Row(
          children: [
            // left
            Expanded(flex: 2, child: Icon(Icons.face, size: 50)),

            // middle
            Expanded(
              flex: 6,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(widget.title, style: TextStyle(fontSize: 20)),
                    Text(widget.subTitle, style: TextStyle(fontSize: 12)),
                  ],
                ),
              ),
            ),

            // right
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Icon(Icons.face, size: 20),
                  Padding(
                    padding: EdgeInsets.only(left: 5.0),
                    child: Text(
                      widget.playerCount.toString(),
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  Icon(Icons.arrow_right, size: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
