import 'package:flutter/material.dart';

class LoadingExample extends StatefulWidget {
  const LoadingExample({super.key});

  @override
  _LoadingExampleState createState() => _LoadingExampleState();
}

class _LoadingExampleState extends State<LoadingExample> {
  bool _isLoading = false; // 控制 Loading 状态
  String _data = '';

  Future<void> fetchData() async {
    setState(() => _isLoading = true); // 显示 Loading
    try {
      // 模拟异步操作（如网络请求）
      await Future.delayed(const Duration(seconds: 2)); // [1](@ref)
      setState(() => _data = '数据加载完成！');
    } catch (e) {
      setState(() => _data = '加载失败：$e');
    } finally {
      setState(() => _isLoading = false); // 隐藏 Loading
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Loading 示例')),
      body: Center(
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_isLoading)
                  const CircularProgressIndicator() // Loading 动画
                else
                  Text(_data),
              ],
            ),
            ElevatedButton(
              onPressed: _isLoading ? null : fetchData, // 防重复点击
              child: const Text('开始加载'),
            ),
          ],
        ),
      ),
    );
  }
}
