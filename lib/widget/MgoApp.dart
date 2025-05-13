import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mgo_client/tcp/tcp_service.dart';
import 'package:mgo_client/widget/RoomPage.dart';
import 'package:mgo_client/widget/ProfilePage.dart';
import 'package:mgo_client/widget/SignInPage.dart';
import 'package:mgo_client/widget/SignupPage.dart';
import 'package:mgo_client/widget/SplashScreen.dart';

import 'MainPage.dart';

class MgoApp extends StatefulWidget {
  const MgoApp({super.key});

  @override
  State<MgoApp> createState() => _MgoAppState();
}

class _MgoAppState extends State<MgoApp> with WidgetsBindingObserver {
TCPService tcpService = TCPService();

void checkAsset() async {
  final manifest = await rootBundle.loadString('AssetManifest.json');
  print(manifest);  // 查看资源是否在列表中
}

  @override
  void initState() {
    super.initState();
    checkAsset();

    WidgetsBinding.instance.addObserver(this);
    tcpService.init();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    tcpService.uninit();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.detached) {
      tcpService.uninit();
    } else if (state == AppLifecycleState.resumed) {
      tcpService.init();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'mgo client',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      routes: {
        '/sign_in_page': (context) => SignInPage(),
        '/sign_up_page': (context) => SignUpPage(),
        '/home': (context) => MainPage(),
        '/profile_page': (context) => ProfilePage(),
        '/room_page': (context) => RoomPage(),
      },
      home: SplashScreen(),
    );
  }
}