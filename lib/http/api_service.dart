import 'package:dio/dio.dart';
import 'package:mgo_client/http/ApiResponse.dart';
import 'package:retrofit/retrofit.dart';
import '../models/user.dart';
import '../models/register_response.dart';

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

    // 创建用户
  @POST("/register")
  Future<ApiResponse<RegisterResponse>> register(@Body() User user);
}
