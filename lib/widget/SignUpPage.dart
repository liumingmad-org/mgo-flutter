import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mgo_client/http/api_service.dart';
import 'package:mgo_client/http/dio_client.dart';
import 'package:mgo_client/http/models/register_request.dart';
import 'package:mgo_client/widget/child/ToastUtils.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  late ApiService apiService;
  RegisterRequest? user;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    apiService = ApiService(DioClient.dio);
  }

  Future<void> signUp(RegisterRequest user) async {
    try {
      updateLoadingState(true);
      final response = await apiService.register(user);
      log(response.message);
      ToastUtils.showMacOSToast(context, response.message);
      if (response.code == 200) {
        Navigator.of(context).pop();
      }

    } catch (e, stack) {
      log("Caught Exception: $e\n$stack");
      ToastUtils.showMacOSToast(context, "Sign Up Failed");

    } finally {
      updateLoadingState(false);
    }
  }

  void updateLoadingState(bool isLoading) {
    setState(() {
      this.isLoading = isLoading;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('注册')),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [if (isLoading) CircularProgressIndicator()],
            ),
          ),
          BodyWidget(onSubmit: signUp, updateLoadingState: updateLoadingState),
        ],
      ),
    );
  }
}

class BodyWidget extends StatelessWidget {
  final Function(RegisterRequest) onSubmit;
  final Function(bool) updateLoadingState;
  BodyWidget({
    super.key,
    required this.onSubmit,
    required this.updateLoadingState,
  });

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

      RegisterRequest newUser = RegisterRequest(
        userId: 0,
        username: username,
        password: password,
        email: email,
      );
      onSubmit(newUser);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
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
    );
  }
}
