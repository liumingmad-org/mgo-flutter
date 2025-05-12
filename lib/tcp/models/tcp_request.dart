class TCPRequest<T> {
  final String action;
  // final String? token;
  final T? data;

  TCPRequest({
    required this.action,
    // this.token,
    this.data,
  });

  // 反序列化：从 JSON Map 到对象
  factory TCPRequest.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT, // 处理 data 的转换函数
  ) {
    return TCPRequest(
      action: json['action'] as String,
      // token: json['token'] as String?,
      data: json['data'] != null && fromJsonT != null 
          ? fromJsonT(json['data']) 
          : json['data'] as T?, // 若未提供转换函数，直接赋值（适用于基本类型）
    );
  }

  // 序列化：从对象到 JSON Map
  Map<String, dynamic> toJson([Object? Function(T)? toJsonT]) {
    return {
      'action': action,
      // 'token': token ?? '',
      'data': data != null 
          ? (toJsonT != null ? toJsonT(data!) : data) // 优先使用转换函数
          : '',
    };
  }
}