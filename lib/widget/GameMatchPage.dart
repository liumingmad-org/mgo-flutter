import 'dart:async';
import 'dart:developer';
import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/models/game_match_request.dart';
import 'package:mgo_client/tcp/models/tcp_request.dart';
import 'package:mgo_client/tcp/server_push_handler.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/utils/Global.dart';
import 'package:mgo_client/widget/RoomPage.dart';

class GameMatchPage extends StatefulWidget {
  const GameMatchPage({super.key});

  @override
  State<GameMatchPage> createState() => _GameMatchPageState();
}

class _GameMatchPageState extends State<GameMatchPage> {
  Timer? _timer;
  late ValueNotifier<int> _waitingNotifier;
  PushMessageListener? _pushMessageListener;

  @override
  void initState() {
    super.initState();
    developer.log("PushListener add listener for onStartGame");
    _pushMessageListener = PushMessageListener(
      onStartGame: (data) async {
        developer.log("PushListener onStartGame");
        onCancelMatch();
        // 等待 100ms再跳转页面，否则有概率关不掉dialog
        await Future.delayed(Duration(milliseconds: 100));
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RoomPage(),
            settings: RouteSettings(
              arguments: {'room_id': data.room.id, 'guest': true},
            ),
          ),
        );
      },
    );
    // 添加监听，等待服务器匹配成功后，接收start_game事件
    TCPService().getServerPushHandler().addMessageListener(
      _pushMessageListener!,
    );
  }

  @override
  void dispose() {
    developer.log("GameMatchItemWidget dispose");
    TCPService().getServerPushHandler().removeMessageListener(
      _pushMessageListener!,
    );
    super.dispose();
  }

  void onGameMatch(int index) {
    TCPService()
        .sendGameMatch(
          TCPRequest<GameMatchRequest>(
            action: 'match_player',
            token: Global.tcpToken,
            data: GameMatchRequest(
              level: 2,
              preTime: 10 * 60,
              readSecondCount: 3,
              moveTime: 60,
            ),
          ),
        )
        .then((response) {
          if (response.code == 200) {
            _waitingNotifier = ValueNotifier(response.data!.waiting_seconds);
            _showMyDialog(context);
            _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
              if (mounted) {
                setState(() => _waitingNotifier.value--);
                if (_waitingNotifier.value <= 0) {
                  onCancelMatch();
                }
              }
            });
          }
        });
  }

  void onCancelMatch() {
    _timer?.cancel();
    Navigator.pop(context);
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
            onGameMatch: onGameMatch,
          ),
          GameMatchItemWidget(
            index: 1,
            title: '5分钟场',
            subTitle: '30秒3次',
            playerCount: 100,
            onGameMatch: onGameMatch,
          ),
          GameMatchItemWidget(
            index: 2,
            title: '20分钟场',
            subTitle: '60秒3次',
            playerCount: 100,
            onGameMatch: onGameMatch,
          ),
        ],
      ),
    );
  }
}

class GameMatchItemWidget extends StatelessWidget {
  final int index;
  final String title;
  final String subTitle;
  final int playerCount;
  final Function? onGameMatch;

  const GameMatchItemWidget({
    super.key,
    required this.index,
    required this.title,
    required this.subTitle,
    required this.playerCount,
    this.onGameMatch,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onGameMatch?.call(index),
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
                    Text(title, style: TextStyle(fontSize: 20)),
                    Text(subTitle, style: TextStyle(fontSize: 12)),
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
                      playerCount.toString(),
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
