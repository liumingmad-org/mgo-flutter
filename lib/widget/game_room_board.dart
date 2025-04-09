import 'package:flutter/material.dart';
import 'package:mgo_client/provider/RoomProvider.dart';
import 'package:provider/provider.dart';

class BoardWidget extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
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
              margin: EdgeInsets.all(30.0), // 四周均设置10像素的外边距
              child: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  double val =
                      constraints.maxHeight > constraints.maxWidth
                          ? constraints.maxWidth
                          : constraints.maxHeight;
                  return CustomPaint(
                    size: Size(val, val),
                    painter: CirclePainter(context),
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
  late final RoomProvider provider;
  CirclePainter(BuildContext context) {
    provider = Provider.of<RoomProvider>(context);
    blackPaint.color = Colors.black;
  }

  final Paint blackPaint =
      Paint()
        ..color = Colors.black;

  void drawLine(Canvas canvas, Size size) {
    blackPaint.style = PaintingStyle.stroke;
    blackPaint.strokeWidth = 2.0;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), blackPaint);

    blackPaint.strokeWidth = 1.0;
    double subWidth = size.width / 18;

    for (int i = 1; i < 18; i++) {
      double dx = i * subWidth;
      canvas.drawLine(Offset(dx, 0), Offset(dx, size.height), blackPaint);
    }

    for (int i = 1; i < 18; i++) {
      double dy = i * subWidth;
      canvas.drawLine(Offset(0, dy), Offset(size.height, dy), blackPaint);
    }
  }

  void drawStar(Canvas canvas, Size size) {
    blackPaint.style = PaintingStyle.fill;
    double oneWidth = size.width / 18;
    final double radius = oneWidth / 4;
    double x, y;

    x = oneWidth * 3;
    y = oneWidth * 3;
    canvas.drawCircle(Offset(x, y), radius, blackPaint);

    x = oneWidth * 9;
    y = oneWidth * 3;
    canvas.drawCircle(Offset(x, y), radius, blackPaint);

    x = oneWidth * 15;
    y = oneWidth * 3;
    canvas.drawCircle(Offset(x, y), radius, blackPaint);

    x = oneWidth * 3;
    y = oneWidth * 9;
    canvas.drawCircle(Offset(x, y), radius, blackPaint);

    x = oneWidth * 9;
    y = oneWidth * 9;
    canvas.drawCircle(Offset(x, y), radius, blackPaint);

    x = oneWidth * 15;
    y = oneWidth * 9;
    canvas.drawCircle(Offset(x, y), radius, blackPaint);

    x = oneWidth * 3;
    y = oneWidth * 15;
    canvas.drawCircle(Offset(x, y), radius, blackPaint);

    x = oneWidth * 9;
    y = oneWidth * 15;
    canvas.drawCircle(Offset(x, y), radius, blackPaint);

    x = oneWidth * 15;
    y = oneWidth * 15;
    canvas.drawCircle(Offset(x, y), radius, blackPaint);
  }

  @override
  void paint(Canvas canvas, Size size) {
    drawLine(canvas, size);
    drawStar(canvas, size);

    // draw stone
  }

  @override
  bool shouldRepaint(CirclePainter oldDelegate) => false;
}
