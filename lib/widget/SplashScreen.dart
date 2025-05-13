import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/utils/Global.dart';
import 'package:mgo_client/widget/child/ToastUtils.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  TCPService service = TCPService();
  Timer? _timer;
  int _countdown = 3; // 倒计时秒数

  @override
 void initState() {
    super.initState();

    // service.init().then((success) {
    //   if (success) {
    //     _navigateToHome();
    //   }
    // });
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _countdown--);
      if (_countdown <= 0) {
        _navigateToHome();
      }
    });
  }

  void _navigateToHome() {
    _timer?.cancel(); // 取消定时器

    if (!service.isConnected()) {
      ToastUtils.showMacOSToast(context, "服务器连接失败");
      return;
    }

    log("splash screen token=${Global.token}");
    if (Global.isLogin() && Global.isTCPLogin()) {
      Navigator.pushReplacementNamed(context, '/home'); // 替换为主页路由
    } else {
      Navigator.pushReplacementNamed(context, '/sign_in_page'); // 替换为登录页路由
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.topRight, // 按钮定位右上角
        children: [
          Image.asset(
            'assets/images/welcome.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ), // 全屏背景图
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextButton(
              onPressed: _navigateToHome, // 手动跳过按钮
              child: Text(
                '跳过 $_countdown秒',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );

    // CachedNetworkImage(
    //   imageUrl:
    //       'http://gips1.baidu.com/it/u=3874647369,3220417986&fm=3028&app=3028&f=JPEG&fmt=auto?w=720&h=1280',
    //   width: 200,
    //   height: 300,
    //   placeholder: (context, url) => Image.asset('assets/images/welcome.png'),
    //   errorWidget:
    //       (context, url, error) =>
    //       Icon(Icons.error_outline),
    //       // Image.asset('assets/images/welcome.png'),
    //   fit: BoxFit.cover, // 填充模式
  }

  @override
  void dispose() {
    _timer?.cancel(); // 防止内存泄漏
    super.dispose();
  }
}
