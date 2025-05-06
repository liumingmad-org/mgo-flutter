import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomBoardBottomBarNotifier.dart';
import 'package:provider/provider.dart';

class BoardBottomBarWidget extends StatelessWidget {
  const BoardBottomBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final RoomBoardBottomBarNotifier provider =
        Provider.of<RoomBoardBottomBarNotifier>(context, listen: false);
    return Row(
      children: [
        SizedBox(width: 10.0),
        TextButton(
          onPressed: provider.onGiveUp,
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.blueGrey),
          ),
          child: Text("认输", style: TextStyle(color: Colors.white)),
        ),

        SizedBox(width: 20.0),
        TextButton(
          onPressed: provider.onPointCounting,
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.blueGrey),
          ),
          child: Text("申请数子", style: TextStyle(color: Colors.white)),
        ),

        SizedBox(width: 20.0),
        TextButton(
          onPressed: provider.onSituation,
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.blueGrey),
          ),
          child: Text("形式判断", style: TextStyle(color: Colors.white)),
        ),

        SizedBox(width: 20.0),
        TextButton(
          onPressed: provider.onRegret,
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.blueGrey),
          ),
          child: Text("悔棋", style: TextStyle(color: Colors.white)),
        ),

        SizedBox(width: 20.0),
        TextButton(
          onPressed: provider.onPassMove,
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.blueGrey),
          ),
          child: Text("停一手", style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
