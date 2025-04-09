import 'package:flutter/material.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          GameRequestItemWidget(title: '1分钟场', subTitle: '20秒3次', playerCount: 100,),
          GameRequestItemWidget(title: '5分钟场', subTitle: '30秒3次', playerCount: 100,),
          GameRequestItemWidget(title: '20分钟场', subTitle: '60秒3次', playerCount: 100,),
        ],
      ),
    );
  }
}

class GameRequestItemWidget extends StatelessWidget {
  final String title;
  final String subTitle;
  final int playerCount;
  const GameRequestItemWidget({
    super.key,
    required this.title,
    required this.subTitle,
    required this.playerCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
                  child: Text(playerCount.toString(), style: TextStyle(fontSize: 12)),
                ),
                Icon(Icons.arrow_right, size: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
