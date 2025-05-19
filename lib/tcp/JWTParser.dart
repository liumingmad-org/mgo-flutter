import 'dart:convert';
import 'dart:developer' as developer;

class JwtHeader {
  String alg = '';
  String? typ;

  JwtHeader({
    required this.alg,
    this.typ,
  });

  factory JwtHeader.fromJson(Map<String, dynamic> json) {
    return JwtHeader(
      alg: json['alg'],
      typ: json['typ']??'',
    );
  }
}

class JwtPayload {
  String? aud;
  int? exp;
  int? iat;
  String? iss;
  String? sub;
  String? user_id;
  JwtPayload({
    this.aud,
    this.exp,
    this.iat,
    this.iss,
    this.sub,
    this.user_id,
  });

  factory JwtPayload.fromJson(Map<String, dynamic> json) {
    return JwtPayload(
      aud: json['aud']??'',
      exp: json['exp']??0,
      iat: json['iat']??0,
      iss: json['iss']??'',
      sub: json['sub']??'',
      user_id: json['user_id']??'',
    );
  }
}

class JwtToken {
  JwtHeader header;
  JwtPayload payload;
  String signature;
  JwtToken({
    required this.header,
    required this.payload,
    required this.signature,
  });
}

 class JWTParser {

  static JwtToken? parse(String token) {
    if (token.isEmpty || token.split('.').length != 3) {
      developer.log('无效的 JWT 格式');
      return null;
    }

    List<String> parts = token.split('.');
    String headerB64 = parts[0];
    String payloadB64 = parts[1];
    String signature = parts[2];

    try {
      String headerJson = JWTParser.base64UrlDecode(headerB64);
      String payloadJson = JWTParser.base64UrlDecode(payloadB64);
      JwtHeader header  = JwtHeader.fromJson(jsonDecode(headerJson));
      JwtPayload payload  = JwtPayload.fromJson(jsonDecode(payloadJson));
      JwtToken token = JwtToken(header: header, payload: payload, signature: signature);
      return token;
    } catch (e) {
      developer.log('解析 JWT 失败: ${e.toString()}');
    }
    return null;
  }

  static String base64UrlDecode(String input) {
    // 补全 padding（Base64 要求长度为4的倍数）
    int paddingLength = (4 - input.length % 4) % 4;
    String normalized = input + '=' * paddingLength;

    String decoded = utf8.decode(base64Url.decode(normalized));
    return decoded;
  }
}