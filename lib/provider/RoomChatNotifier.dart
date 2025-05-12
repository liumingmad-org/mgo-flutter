import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/models/chat_message.dart';
import 'package:mgo_client/tcp/models/chat_message_request.dart';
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

  List<dynamic> get datas => datas;
  bool get isLoading => _isLoading;

  bool _disposed = false;
  PushMessageListener? _pushMessageListener;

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

    _pushMessageListener = PushMessageListener();

    TCPService().getServerPushHandler().addMessageListener(
      _pushMessageListener!,
    );

    // fetchData();
  }

  Future<void> fetchData() async {
    _isLoading = true;
    notifyListeners();

    final response = await TCPService().getChatList(
      TCPRequest<ChatMessageRequest>(
        action: 'get_chat_list',
        data: ChatMessageRequest(room_id: _room.id),
      ),
    );
    _datas = response.data ?? [];

    _isLoading = false;
    notifyListeners();
  }
}
