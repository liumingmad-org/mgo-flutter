import 'package:dio/dio.dart';
import 'package:mgo_client/bean/user_info.dart';
import 'package:mgo_client/http/ApiResponse.dart';
import 'package:mgo_client/http/models/login_request.dart';
import 'package:mgo_client/http/models/login_response.dart';
import 'package:mgo_client/http/models/register_request.dart';
import 'package:retrofit/retrofit.dart';
import 'models/register_response.dart';

part 'api_service.g.dart'; // 生成的 Retrofit 代码

// 指定 API 的 Base URL
@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST("/register")
  Future<ApiResponse<RegisterResponse>> register(@Body() RegisterRequest request);

  @POST("/login")
  Future<ApiResponse<LoginResponse>> login(@Body() LoginRequest request);

  @GET("/api/users/logout")
  Future<ApiResponse> logout();

  @GET("/api/users/me")
  Future<ApiResponse<MyInfo>> myinfo();

  @GET("/api/users/usernames")
  Future<ApiResponse> test();
}
