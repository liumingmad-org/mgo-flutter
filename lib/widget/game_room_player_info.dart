import 'package:flutter/material.dart';

class BoardPlayerInfoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          // player avatar, timer
          Expanded(
            flex: 1,
            child: Container(
              child: Row(
                children: [
                  Container(
                    color: Colors.blue,
                    margin: EdgeInsets.all(10.0),
                    child: Column(children: [Text('Player 1'), Text('00:00')]),
                  ),
                  Container(
                    color: Colors.red,
                    margin: EdgeInsets.all(10.0),
                    child: Column(children: [Text('Player 2'), Text('00:00')]),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
