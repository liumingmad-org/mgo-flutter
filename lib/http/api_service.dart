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
@RestApi(baseUrl: "http://localhost:8080")
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  // // 获取用户信息
  // @GET("/user/{id}")
  // Future<User> getUser(@Path("id") int id);

  // // 获取用户列表
  // @GET("/user")
  // Future<List<User>> getUsers();

  // // 更新用户信息
  // @PUT("/user/{id}")
  // Future<User> updateUser(@Path("id") int id, @Body() User user);

  // // 删除用户
  // @DELETE("/user/{id}")
  // Future<void> deleteUser(@Path("id") int id);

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
