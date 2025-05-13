import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/models/chat_message.dart';
import 'package:mgo_client/tcp/models/chat_message_request.dart';
import 'package:mgo_client/tcp/models/get_chat_messages_request.dart';
import 'package:mgo_client/tcp/models/room.dart';
import 'package:mgo_client/tcp/models/tcp_request.dart';
import 'package:mgo_client/tcp/server_push_handler.dart';
import 'package:mgo_client/tcp/tcp_service.dart';

class RoomChatNotifier with ChangeNotifier {
  late BuildContext _context;
  late Room _room;
  Room get room => _room;

  List<ChatMessage> _datas = [];
  bool _isLoading = false;

  List<ChatMessage> get datas => _datas;
  bool get isLoading => _isLoading;

  bool _disposed = false;
  PushMessageListener? _pushMessageListener;

  final TextEditingController _editingController = TextEditingController();
  TextEditingController get editingController => _editingController;

  final ScrollController _scrollController = ScrollController();
  ScrollController get scrollController => _scrollController;
  bool _shouldScrollToBottom = false;
  bool get shouldScrollToBottom => _shouldScrollToBottom;

  @override
  void dispose() {
    _disposed = true;
    TCPService().getServerPushHandler().removeMessageListener(
      _pushMessageListener!,
    );
    super.dispose();
  }

  RoomChatNotifier(BuildContext context, Room room) {
    init(context, room);
  }

  void init(BuildContext context, Room room) {
    _context = context;
    _room = room;

    _pushMessageListener = PushMessageListener(
      onChat: (message) {
        if (room.id != message.room_id) return;

        datas.add(message);
        _editingController.clear();
        _shouldScrollToBottom = true;
        notifyListeners();
      },
    );

    TCPService().getServerPushHandler().addMessageListener(
      _pushMessageListener!,
    );

  }

  Future<void> refresh() async {
    _shouldScrollToBottom = false;
    await _fetchData();
  }

  void initData() async {
    _shouldScrollToBottom = true;
    await _fetchData();
  }

  Future<void> _fetchData() async {
    _isLoading = true;
    notifyListeners();

    final response = await TCPService().getChatList(
      TCPRequest<GetChatMessagesRequest>(
        action: 'get_chat_list',
        data: GetChatMessagesRequest(room_id: _room.id),
      ),
    );
    _datas = response.data ?? [];

    _isLoading = false;
    notifyListeners();
  }

  void sendMessage() async {
    String message = _editingController.text;
    final response = await TCPService().sendMessage(
      TCPRequest<ChatMessageRequest>(
        action: 'chat',
        data: ChatMessageRequest(
          room_id: _room.id,
          text: message,
        ),
      ),
    );
  }
}
