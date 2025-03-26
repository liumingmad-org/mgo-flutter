import 'dart:developer';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mgo_client/http/api_service.dart';
import 'package:mgo_client/http/dio_client.dart';
import 'package:mgo_client/models/login_request.dart';
import 'package:mgo_client/utils/shared_preferences.dart';
import 'package:mgo_client/widget/child/ToastUtils.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  late ApiService apiService;
  LoginRequest? user;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    apiService = ApiService(DioClient.dio);
  }

  Future<void> signIn(LoginRequest request) async {
    try {
      updateLoadingState(true);
      final response = await apiService.login(request);
      LocalStorage.saveToken(response.data!.token ?? "");
      ToastUtils.showMacOSToast(context, response.message);
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/main_page',
        (route) => false,
      );
      // await Future.delayed(const Duration(seconds: 2));
    } catch (e, stack) {
      log("Caught Exception: $e\n$stack");
      ToastUtils.showMacOSToast(context, "Sign In Failed");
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
      appBar: AppBar(title: const Text('登录')),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [if (isLoading) CircularProgressIndicator()],
            ),
          ),
          // Center(
          //   child: Column(
          //     mainAxisSize: MainAxisSize.min,
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     crossAxisAlignment: CrossAxisAlignment.center,
          //     children: [if (isLoading) CircularProgressIndicator()],
          //   ),
          // ),
          BodyWidget(onSubmit: signIn, updateLoadingState: updateLoadingState),
        ],
      ),
    );
  }
}

class BodyWidget extends StatelessWidget {
  final Function(LoginRequest) onSubmit;
  final Function(bool) updateLoadingState;
  BodyWidget({
    super.key,
    required this.onSubmit,
    required this.updateLoadingState,
  });

  // 创建 TextEditingController 用于控制用户名和密码输入框
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // 用于表单验证
  final _formKey = GlobalKey<FormState>();

  // 提交表单时获取用户名和密码
  void _submitForm(BuildContext context) {
    if (_formKey.currentState?.validate() ?? false) {
      // 获取输入的用户名和密码
      String username = _usernameController.text;
      String password = _passwordController.text;

      // 打印用户名和密码（通常这里会调用API进行登录验证）
      log('Username: $username');
      log('Password: $password');

      LoginRequest request = LoginRequest(
        username: username,
        password: password,
      );
      onSubmit(request);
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
                  labelText: "Enter username",
                  // border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your username";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(labelText: "Password"),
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
                  _submitForm(context);
                },
                child: Text("Sign In"),
              ),
              SizedBox(height: 50),
              Center(
                child: RichText(
                  text: TextSpan(
                    text: "Click here to ",
                    style: TextStyle(color: Colors.black, fontSize: 20),
                    children: [
                      TextSpan(
                        text: "Sign Up",
                        style: TextStyle(color: Colors.blue),
                        recognizer:
                            TapGestureRecognizer()
                              ..onTap = () {
                                log("Sign Up clicked!");
                                Navigator.pushNamed(context, '/sign_up_page');
                              },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
