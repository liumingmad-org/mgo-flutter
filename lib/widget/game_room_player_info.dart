import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomTimerNotifier.dart';
import 'package:provider/provider.dart';

class BoardPlayerInfoWidget extends StatelessWidget {
  const BoardPlayerInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    RoomTimerNotifier provider = Provider.of<RoomTimerNotifier>(context, listen: true);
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
                Text(provider.blackName),
                SizedBox(height: 5.0),
                Text(provider.blackTimeText)
                ]),
            ),
            Expanded(
              flex: 1,
              child: Column(children: [
                Icon(Icons.face_2),
                SizedBox(height: 10.0),
                Text(provider.whiteName),
                SizedBox(height: 5.0),
                Text(provider.whiteTimeText)
                ]),
            ),
          ],
        ),
      ),
    );
  }
}
