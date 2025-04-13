
// {
// 	"action": "start_game",
// 	"data": {
// 		"moveTime": 60,
// 		"preTime": 5,
// 		"readSecondCount": 3,
// 		"room": {
// 			"id": "22_1744541146907",
// 			"players": [{
// 				"id": "22",
// 				"level": 2,
// 				"name": "ming"
// 			}, {
// 				"id": "23",
// 				"level": 2,
// 				"name": "king"
// 			}]
// 		}
// 	}
// }
class PushMessage<T> {
  final String action;
  final T? data;

  PushMessage({
    required this.action,
    this.data,
  });

  // 反序列化：从 JSON Map 到对象
  factory PushMessage.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT, // 处理 data 的转换函数
  ) {
    return PushMessage(
      action: json['action'] as String,
      data: json['data'] != null && fromJsonT != null
          ? fromJsonT(json['data'])
          : json['data'] as T?, // 若未提供转换函数，直接赋值（适用于基本类型）
    );
  }
}
