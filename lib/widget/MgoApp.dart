import 'package:flutter/material.dart';
import 'package:mgo_client/widget/ProfilePage.dart';
import 'package:mgo_client/widget/SignInPage.dart';
import 'package:mgo_client/widget/SignupPage.dart';

import 'MainPage.dart';

class MgoApp extends StatefulWidget {
  const MgoApp({super.key});

  @override
  State<MgoApp> createState() => _MgoAppState();
}

class _MgoAppState extends State<MgoApp> {
  bool isLogin = false;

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
        '/main_page': (context) => MainPage(),
        '/profile_page': (context) => ProfilePage(),
      },
      home: isLogin ? MainPage() : SignInPage(),
    );
  }
}