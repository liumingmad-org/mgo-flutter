import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomChatNotifier.dart';
import 'package:provider/provider.dart';

class GameRoomChatWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = context.watch<RoomChatNotifier>();
    return Column(
      children: [
        Expanded(
          flex: 9,
          child:
              model.isLoading
                  ? Center(child: CircularProgressIndicator())
                  : RefreshIndicator(
                    onRefresh: model.fetchData,
                    child: ListView.builder(
                      itemCount: model.datas.length,
                      itemBuilder: (context, index) {
                        final one = model.datas[index];
                        return ListTile(
                          title: Text(one.name),
                          subtitle: Text(one.text),
                        );
                      },
                    ),
                  ),
        ),
        Expanded(
          flex: 1,
          child: Row (
            children: [
              Expanded(
                flex: 3,
                child: TextField(
                  controller: model.editingController,
                  decoration: InputDecoration(
                    hintText: '请输入内容',
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: ElevatedButton(
                  onPressed: (){
                    model.sendMessage();
                  },
                  child: Icon(Icons.send),
                )
              )
            ]
          ),
        ),
      ],
    );
  }
}
