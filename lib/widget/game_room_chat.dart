import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomChatNotifier.dart';
import 'package:provider/provider.dart';

class GameRoomChatWidget extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final model = context.watch<RoomChatNotifier>();
    return Scaffold(
      body:
          model.isLoading
              ? Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                onRefresh: model.fetchData,
                child: ListView.builder(
                  itemCount: model.datas.length,
                  itemBuilder: (context, index) {
                    final one = model.datas[index];
                    return ListTile(
                      title: Text(one['name']),
                      subtitle: Text(one['text']),
                    );
                  },
                ),
              ),
    );
  }
}
