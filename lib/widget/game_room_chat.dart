import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomChatNotifier.dart';
import 'package:provider/provider.dart';

class GameRoomChatWidget extends StatefulWidget {
  @override
  State<GameRoomChatWidget> createState() => _GameRoomChatWidgetState();
}

class _GameRoomChatWidgetState extends State<GameRoomChatWidget> {
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    // 每次数据变化后都滚一次底部
    Provider.of<RoomChatNotifier>(
      context,
      listen: false,
    ).addListener(_onMessagesUpdated);
  }

  void _onMessagesUpdated() {
    // 等到下一帧（UI 挂载完成）再滚动
    final model = Provider.of<RoomChatNotifier>(context, listen: false);
    if (model.shouldScrollToBottom) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_controller.hasClients) {
          _controller.animateTo(
            _controller.position.maxScrollExtent,
            duration: Duration(milliseconds: 200),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }

  @override
  void dispose() {
    Provider.of<RoomChatNotifier>(
      context,
      listen: false,
    ).removeListener(_onMessagesUpdated);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<RoomChatNotifier>();
    return Column(
      children: [
        Expanded(
          flex: 85,
          child:
              model.isLoading
                  ? Center(child: CircularProgressIndicator())
                  : RefreshIndicator(
                    onRefresh: model.refresh,
                    child: ListView.builder(
                      controller: _controller,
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
          flex: 10,
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: TextField(
                  controller: model.editingController,
                  decoration: InputDecoration(hintText: '请输入内容'),
                ),
              ),
              Expanded(
                flex: 1,
                child: ElevatedButton(
                  onPressed: () {
                    model.sendMessage();
                  },
                  child: Icon(Icons.send),
                ),
              ),
            ],
          ),
        ),

        Expanded(flex: 5, child: SizedBox(height: 20)),
      ],
    );
  }
}
