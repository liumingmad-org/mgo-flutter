import 'package:flutter/material.dart';

class BoardPlayerInfoWidget extends StatefulWidget {
  @override
  State<BoardPlayerInfoWidget> createState() => _BoardPlayerInfoWidgetState();
}

class _BoardPlayerInfoWidgetState extends State<BoardPlayerInfoWidget> {
  _BoardPlayerInfoWidgetState() {
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Container(
        margin: EdgeInsets.all(10.0),
        child: Row(
          children: [
            Expanded (
              flex: 1,
              child: Column(children: [
                Icon(Icons.face),
                SizedBox(height: 10.0),
                Text('Player 1'),
                SizedBox(height: 5.0),
                Text('00:00')
                ]),
            ),
            Expanded(
              flex: 1,
              child: Column(children: [
                Icon(Icons.face_2),
                SizedBox(height: 10.0),
                Text('Player 2'),
                SizedBox(height: 5.0),
                Text('00:00')
                ]),
            ),
          ],
        ),
      ),
    );
  }
}
