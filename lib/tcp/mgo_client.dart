import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:developer' as developer;

import 'package:mgo_client/tcp/protocol_parser.dart';
import 'package:mgo_client/tcp/server_push_handler.dart';

class MgoClient {

  late Socket _socket;

  final ProtocolParser _parser = ProtocolParser();
  List<int> _buffer = [];

  ServerPushHandler _serverPushHandler = ServerPushHandler();
  ServerPushHandler getServerPushHandler() {
    return _serverPushHandler;
  }

  int _requestId = 0;
  final Map<int, Function(dynamic)> _callbacks = {};

  bool _connected = false;

  bool isConnected() {
    return _connected;
  }

  Future<bool> connect(String host, int port) async {
    _socket = await Socket.connect(host, port);
    developer.log("连接成功");
    _connected = true;

    _socket.listen(
      (data) {
        _buffer.addAll(data);

        while (_buffer.length >= HEADER_SIZE) {
          int len = _parser.existOneProtocol(_buffer);
          if (len <= 0) {
            break;
          }

          ProtocolHeader? header = _parser.parseHeader(_buffer, len);
          if (header != null) {
            if (header.command == COMMAND_HEART) {

            } else if (header.command == COMMAND_AUTH) {

            } else if (header.command == COMMAND_QUERY) {

            } else if (header.command == COMMAND_BUSSNESS) {
              List<int> respData = _buffer.sublist(
                HEADER_SIZE,
                HEADER_SIZE + header.dataLength,
              );
              final jsonStr = utf8.decode(respData);
              developer.log("${header.serialNumber} $jsonStr");
              final json = jsonDecode(jsonStr);

              int requestId = header.serialNumber;
              if (_callbacks.containsKey(requestId)) {
                _callbacks[requestId]?.call(json);
                _callbacks.remove(requestId);
              }

            } else if (header.command == COMMAND_SERVER_PUSH) {
              List<int> respData = _buffer.sublist(
                HEADER_SIZE,
                HEADER_SIZE + header.dataLength,
              );
              final jsonStr = utf8.decode(respData);
              developer.log("server push: ${header.serialNumber} $jsonStr");

              final json = jsonDecode(jsonStr);
              _serverPushHandler.run(json);
            }

            // 删除处理过的数据
            _buffer = _buffer.sublist(HEADER_SIZE + header.dataLength);
          }
        }
        _parser.clearInvalidData(_buffer);

      },
      onDone: () {
        developer.log('服务器已关闭连接');
        _socket.destroy();
        _connected = false;
      },
      onError: (error) {
        developer.log('发生错误：$error');
        _socket.destroy();
        _connected = false;
      },
    );
    return true;
  }


  void send(String action, String json, Function(dynamic) onResponse) {
    _requestId++;
    _callbacks[_requestId] = onResponse;

    developer.log("${action}, $_requestId,  $json");

    List<int> jsonBytes = utf8.encode(json);
    ByteData byteData = ByteData(13 + jsonBytes.length);
    byteData.setUint8(0, 'M'.codeUnitAt(0));
    byteData.setUint8(1, 'O'.codeUnitAt(0));
    byteData.setUint8(2, 'G'.codeUnitAt(0));
    byteData.setUint8(3, 'O'.codeUnitAt(0));
    byteData.setUint8(4, 0x01);
    byteData.setUint8(5, 0x01);
    byteData.setUint8(6, COMMAND_BUSSNESS);
    byteData.setUint16(7, _requestId, Endian.big);
    byteData.setUint32(9, jsonBytes.length, Endian.big);
    for (int i = 0; i < jsonBytes.length; i++) {
      byteData.setUint8(13 + i, jsonBytes[i]);
    }

    _socket.add(byteData.buffer.asUint8List());
    _socket.flush();
  }

  void close() {
    _socket.destroy();
  }
}
