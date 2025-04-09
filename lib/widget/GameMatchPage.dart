import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/models/game_match_request.dart';
import 'package:mgo_client/tcp/models/game_match_response.dart';
import 'package:mgo_client/tcp/models/tcp_request.dart';
import 'package:mgo_client/tcp/models/tcp_response.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/utils/Global.dart';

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

class GameMatchItemWidget extends StatelessWidget {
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

  void onGameMatch() async {
    await TCPService()
        .sendGameMatch(
          TCPRequest<GameMatchRequest>(
            action: 'match_player',
            token: Global.tcpToken,
            data: GameMatchRequest(level: index),
          ),
        )
        .then((response) {
          log(response.message);
          log(response.data.toString());
          return response;
        });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onGameMatch(),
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
