import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mgo_client/http/api_service.dart';
import 'package:mgo_client/http/dio_client.dart';
import 'package:mgo_client/utils/Global.dart';
import 'package:mgo_client/utils/shared_preferences.dart';
import 'package:mgo_client/widget/ProfilePage.dart';
import 'package:mgo_client/widget/RoomListPage.dart';
import 'package:mgo_client/widget/TestPage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MainPage> {
  ApiService apiService = ApiService(DioClient.dio);

  @override
  void initState() {
    super.initState();
  }

  var _selectedIndex = 0;
  final List<Widget> _pages = [
    Center(child: RoomListPage()),
    // Center(child: Testpage()),
    Center(child: Text('Game Request Page', style: TextStyle(fontSize: 24))),
    Center(child: ProfilePage()),
  ];

  void logout() async {
    await apiService.logout().then((response) {
      log('logout:${response.message}');
      return LocalStorage.deleteToken();
    }).then((_) => Navigator.pushNamedAndRemoveUntil(context, '/sign_in_page', (route) => false)
    ).catchError((e, stack) => log('Error: $e\n$stack'));
  }

  void _onItemTapped(int index) {
    setState(() {});
    _selectedIndex = index;
    if (index == 2) {
      // logout();
      // Navigator.pushNamed(context, "/test_page");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 100,
        leading: Builder(
          builder: (BuildContext context) {
            return InkWell(
              onTap: () {
                log('删除token');
                LocalStorage.deleteToken();
              },
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.account_tree_outlined),
                    onPressed: null,
                    tooltip:
                        MaterialLocalizations.of(context).openAppDrawerTooltip,
                  ),
                  SizedBox(width: 3),
                  Expanded(
                    child: Text(
                      Global.myInfo!.username ?? 'error',
                      overflow: TextOverflow.ellipsis, // 超出部分显示省略号
                      softWrap: false, // 禁止换行，确保文本只在一行显示
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      body: _pages[_selectedIndex], //
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Room',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.ac_unit_sharp),
            label: 'Game',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.safety_check),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex, // 当前选中的索引
        selectedItemColor: Colors.blue, // 选中项的颜色
        unselectedItemColor: Colors.grey, // 未选中项的颜色
        onTap: _onItemTapped, // 点
      ),
    );
  }
}
