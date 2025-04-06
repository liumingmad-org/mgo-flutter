class TCPResponse<T> {
  final int code;
  final String message;
  final T? data;

  TCPResponse({
    required this.code,
    required this.message,
    this.data,
  });

  // 反序列化：从 JSON Map 到对象
  factory TCPResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT, // 处理 data 的转换函数
  ) {
    return TCPResponse(
      code: json['code'] as int,
      message: json['message'] as String,
      data: json['data'] != null && fromJsonT != null
          ? fromJsonT(json['data'])
          : json['data'] as T?, // 若未提供转换函数，直接赋值（适用于基本类型）
    );
  }

  // 序列化：从对象到 JSON Map
  Map<String, dynamic> toJson([Object? Function(T)? toJsonT]) {
    return {
      'code': code,
      'message': message,
      'data': data != null
          ? (toJsonT != null ? toJsonT(data!) : data)
          : null,
    };
  }
}