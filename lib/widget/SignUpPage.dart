import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mgo_client/http/api_service.dart';
import 'package:mgo_client/http/dio_client.dart';
import 'package:mgo_client/models/user.dart';
import 'package:mgo_client/widget/child/ToastUtils.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  late ApiService apiService;
  User? user;

  @override
  void initState() {
    super.initState();
    apiService = ApiService(DioClient.dio);
  }

  Future<void> signUp(User user) async {
    try {
      final response = await apiService.createUser(user);
      
      String text = "";
      if (response.code == 200) {
        final userData = response.data; // 直接获取 User 对象
        text = "创建用户成功: ${userData.userName}";
      } else {
        text = "服务器返回错误: ${response.message}";
      }
      log(text);
      ToastUtils.showMacOSToast(context, text);
      // Fluttertoast.showToast(
      //   msg: text, // 提示内容
      //   toastLength: Toast.LENGTH_SHORT, // 显示时长（SHORT:2秒，LONG:3.5秒）
      //   gravity: ToastGravity.BOTTOM, // 位置（TOP/CENTER/BOTTOM）
      //   backgroundColor: Colors.black54, // 背景色
      //   textColor: Colors.white, // 文字颜色
      //   fontSize: 14.0, // 字体大小
      // );
    } catch (e) {
      log('Error create user: $e');
    }
  }

  // 创建 TextEditingController 用于控制用户名和密码输入框
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  // 用于表单验证
  final _formKey = GlobalKey<FormState>();

  // 提交表单时获取用户名和密码
  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      // 获取输入的用户名和密码
      String username = _usernameController.text;
      String password = _passwordController.text;
      String email = _emailController.text;

      // 打印用户名和密码（通常这里会调用API进行登录验证）
      log('Username: $username');
      log('Password: $password');
      log('Email: $email');

      User newUser = User(
        userId: 0,
        userName: username,
        password: password,
        email: email,
      );
      signUp(newUser);

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign Up')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _usernameController,
                  decoration: InputDecoration(
                    labelText: "Enter name",
                    // border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your name";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(labelText: "Enter password"),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your password";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: "Enter email",
                    // border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    _submitForm();
                  },
                  child: Text("Sign Up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
