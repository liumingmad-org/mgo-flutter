import 'dart:convert';
import 'dart:ffi';

import 'package:mgo_client/tcp/models/tcp_response.dart';

const int HEADER_SIZE = 13;
const String MAGIC_NUMBER = "MOGO";

const int HEART_BEAT_INTERVAL = 30 * 1000; // 30s
const int COMMAND_HEART     =   1;
const int COMMAND_AUTH      =   2;
const int COMMAND_QUERY     =   3;
const int COMMAND_BUSSNESS  =   4;

class ProtocolHeader {
  // MOGO
  List<int> magic_number = MAGIC_NUMBER.codeUnits;

  // 1
  int version = 0;

  // JSON: 0
  int serializationMethod = 0;

  // HEART:   0
  // AUTH:    1
  // MOVE:    2
  // QUERY:   3
  int command = 0;

  // no
  int serialNumber = 0;

  // 129
  int dataLength = 0;
}

class Protocol {
  ProtocolHeader header = ProtocolHeader();
  List<Uint8> data = [];
}

class ProtocolParser {




  // 检查并删除ringbuffer中无效的data
  void clearInvalidData(List<int> buf) {
    int index = 0;
    for (int i = 0; i < buf.length - 4; i++) {
      if (buf[i] == 'M'.codeUnitAt(0) &&
          buf[i + 1] == 'O'.codeUnitAt(0) &&
          buf[i + 2] == 'G'.codeUnitAt(0) &&
          buf[i + 3] == 'O'.codeUnitAt(0)) {
        index = i;
        break;
      }
    }
    if (index > 0) {
      buf.removeRange(0, index);
    }
  }

  // 检测ringbuffer里是否包含一个完整的协议, 如果存在，返回长度，不存在返回0
  int existOneProtocol(List<int> buf) {
    if (buf.length < HEADER_SIZE) {
      return 0;
    }

    // magic_number
    for (int i = 0; i < 4; i++) {
      if (buf[i] != (MAGIC_NUMBER[i].codeUnits[0])) {
        return 0;
      }
    }

    // data_length
    int dataLen = (buf[9] << 24) | (buf[10] << 16) | (buf[11] << 8) | buf[12];
    int procLen = HEADER_SIZE + dataLen;
    if (procLen > buf.length) {
      return 0;
    }

    return procLen;
  }

  ProtocolHeader? parseHeader(List<int> buf, int len) {
    if (len < HEADER_SIZE) {
      return null;
    }

    // magic_number
    for (int i = 0; i < 4; i++) {
      if (buf[i] != (MAGIC_NUMBER[i].codeUnits[0])) {
        return null;
      }
    }

    ProtocolHeader header = ProtocolHeader();
    // version
    header.version = buf[4];

    // serialization_method
    header.serializationMethod = buf[5];

    // command
    header.command = buf[6];

    // serial_number
    header.serialNumber = (buf[7] << 8) | buf[8];

    // data_length
    header.dataLength =
        (buf[9] << 24) | (buf[10] << 16) | (buf[11] << 8) | buf[12];

    return header;
  }
}
