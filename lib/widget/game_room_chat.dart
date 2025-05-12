import 'package:flutter/material.dart';

class GameRoomChatWidget extends StatefulWidget {
  @override
  State<GameRoomChatWidget> createState() => _GameRoomChatWidgetState();
}

class _GameRoomChatWidgetState extends State<GameRoomChatWidget> {
  List<dynamic> datas = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    // final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
    // if (response.statusCode == 200) {
    //   setState(() {
    //     posts = json.decode(response.body);
    //     isLoading = false;
    //   });
    // } else {
    //   throw Exception('Failed to load posts');
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: fetchData,
              child: ListView.builder(
                itemCount: datas.length,
                itemBuilder: (context, index) {
                  final one = datas[index];
                  return ListTile(
                    title: Text(one['name']),
                    subtitle: Text(one['text']),
                  );
                },
              ),
            ),
    );
  }
}