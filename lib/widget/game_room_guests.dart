import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomGuestNotifier.dart';
import 'package:provider/provider.dart';

class GameRoomGuestWidget extends StatefulWidget {
  @override
  State<GameRoomGuestWidget> createState() => _GameRoomGuestWidgetState();
}

class _GameRoomGuestWidgetState extends State<GameRoomGuestWidget> {
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<RoomGuestNotifier>();
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: ListView.builder(
            controller: _controller,
            itemCount: model.datas.length,
            itemBuilder: (context, index) {
              final one = model.datas[index];
              return ListTile(title: Text(one.name), subtitle: Text(one.level.toString()));
            },
          ),
        ),
      ],
    );
  }
}
