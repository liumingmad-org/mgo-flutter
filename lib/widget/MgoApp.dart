import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mgo_client/widget/BoardPage.dart';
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

class _MgoAppState extends State<MgoApp> {
  bool isLogin = false;

void checkAsset() async {
  final manifest = await rootBundle.loadString('AssetManifest.json');
  print(manifest);  // 查看资源是否在列表中
}

  @override
  void initState() {
    super.initState();

    checkAsset();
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
        '/board_page': (context) => BoardPage(),
      },
      home: SplashScreen(),
    );
  }
}