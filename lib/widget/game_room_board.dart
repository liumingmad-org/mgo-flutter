import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomBoardNotifier.dart';
import 'package:provider/provider.dart';

class BoardWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final RoomBoardNotifier provider = Provider.of<RoomBoardNotifier>(
      context,
      listen: false,
    );
    return Expanded(
      flex: 65,
      child: Container(
        child: Stack(
          alignment: Alignment.topLeft, // 按钮定位右上角
          children: [
            Image.asset(
              'assets/images/wood.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Container(
              // alignment: Alignment.center,
              margin: EdgeInsets.all(30.0), // 四周均设置10像素的外边距
              child: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  double val =
                      constraints.maxHeight > constraints.maxWidth
                          ? constraints.maxWidth
                          : constraints.maxHeight;
                  return GestureDetector(
                    onTapDown: (TapDownDetails details) {
                      provider.onTapDown(
                        val,
                        details.localPosition.dx,
                        details.localPosition.dy,
                      );
                    },
                    child: Consumer<RoomBoardNotifier>(
                      builder:
                          (context, value, child) => CustomPaint(
                            size: Size(val, val),
                            painter: CirclePainter(context),
                          ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CirclePainter extends CustomPainter {
  late final RoomBoardNotifier provider;
  CirclePainter(BuildContext context) {
    provider = Provider.of<RoomBoardNotifier>(context);
  }

  void drawLine(Canvas canvas, Size size) {
    final Paint paint = Paint();
    paint.color = Colors.black;
    paint.style = PaintingStyle.stroke;

    paint.strokeWidth = 2.0;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    paint.strokeWidth = 1.0;
    double subWidth = size.width / 18;

    for (int i = 1; i < 18; i++) {
      double dx = i * subWidth;
      canvas.drawLine(Offset(dx, 0), Offset(dx, size.height), paint);
    }

    for (int i = 1; i < 18; i++) {
      double dy = i * subWidth;
      canvas.drawLine(Offset(0, dy), Offset(size.height, dy), paint);
    }
  }

  void drawStar(Canvas canvas, Size size) {
    final Paint paint = Paint();
    paint.color = Colors.black;
    paint.style = PaintingStyle.fill;

    double oneWidth = size.width / 18;
    final double radius = oneWidth / 4;
    double x, y;

    x = oneWidth * 3;
    y = oneWidth * 3;
    canvas.drawCircle(Offset(x, y), radius, paint);

    x = oneWidth * 9;
    y = oneWidth * 3;
    canvas.drawCircle(Offset(x, y), radius, paint);

    x = oneWidth * 15;
    y = oneWidth * 3;
    canvas.drawCircle(Offset(x, y), radius, paint);

    x = oneWidth * 3;
    y = oneWidth * 9;
    canvas.drawCircle(Offset(x, y), radius, paint);

    x = oneWidth * 9;
    y = oneWidth * 9;
    canvas.drawCircle(Offset(x, y), radius, paint);

    x = oneWidth * 15;
    y = oneWidth * 9;
    canvas.drawCircle(Offset(x, y), radius, paint);

    x = oneWidth * 3;
    y = oneWidth * 15;
    canvas.drawCircle(Offset(x, y), radius, paint);

    x = oneWidth * 9;
    y = oneWidth * 15;
    canvas.drawCircle(Offset(x, y), radius, paint);

    x = oneWidth * 15;
    y = oneWidth * 15;
    canvas.drawCircle(Offset(x, y), radius, paint);
  }

  void drawStone(Canvas canvas, Size size) {
    List<List<int>> board = provider.board;
    int boardSize = board.length;

    final Paint paint = Paint();
    paint.color = Colors.black;
    paint.style = PaintingStyle.fill;

    double oneWidth = size.width / 18;
    final double radius = oneWidth / 2;

    for (int i = 0; i < boardSize; i++) {
      for (int j = 0; j < boardSize; j++) {
        if (board[i][j] == 'B'.codeUnitAt(0)) {
          paint.color = Colors.black;
        } else if (board[i][j] == 'W'.codeUnitAt(0)) {
          paint.color = Colors.white;
        } else {
          continue;
        }
        double x = oneWidth * i;
        double y = oneWidth * j;
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    drawLine(canvas, size);
    drawStar(canvas, size);
    drawStone(canvas, size);
  }

  @override
  bool shouldRepaint(CirclePainter oldDelegate) => false;
}
