import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/models/player.dart';
import 'package:mgo_client/tcp/models/room.dart';
import 'package:mgo_client/tcp/server_push_handler.dart';
import 'package:mgo_client/tcp/tcp_service.dart';

class RoomGuestNotifier with ChangeNotifier {
  late BuildContext _context;
  late Room _room;
  Room get room => _room;

  List<Player> _datas = [];
  bool _isLoading = false;

  List<Player> get datas => _datas;
  bool get isLoading => _isLoading;

  bool _disposed = false;
  PushMessageListener? _pushMessageListener;

  final ScrollController _scrollController = ScrollController();
  ScrollController get scrollController => _scrollController;

  @override
  void dispose() {
    _disposed = true;
    TCPService().getServerPushHandler().removeMessageListener(
      _pushMessageListener!,
    );
    super.dispose();
  }

  RoomGuestNotifier(BuildContext context, Room room) {
    init(context, room);
  }

  void init(BuildContext context, Room room) {
    _context = context;
    _room = room;

    _datas = _room.players;

    _pushMessageListener = PushMessageListener(
  
    );

    TCPService().getServerPushHandler().addMessageListener(
      _pushMessageListener!,
    );

  }

}
