import 'package:flutter/material.dart';

class Player {
  double x;
  double y;
  double width;
  double height;
  int lives;

  Player({
    required this.x,
    required this.y,
    this.width = 46,
    this.height = 46,
    this.lives = 3,
  });

  void moveLeft(double screenWidth) {
    x -= 15;
    if (x < 10) x = 10;
  }

  void moveRight(double screenWidth) {
    x += 15;
    if (x > screenWidth - width - 10) x = screenWidth - width - 10;
  }

  Widget render() {
    return CustomPaint(
      size: Size(width, height),
      painter: ExactPlayerPainter(),
    );
  }
}

class ExactPlayerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // 1. Triangulito inferior de color blanco (en la base trasera tal como lo dibujaste)
    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final whitePath = Path()
      ..moveTo(size.width * 0.3, size.height * 0.7)
      ..lineTo(size.width * 0.7, size.height * 0.7)
      ..lineTo(size.width / 2, size.height)
      ..close();

    canvas.drawPath(whitePath, whitePaint);

    // 2. Cuerpo principal: Triángulo verde superior
    final greenPaint = Paint()
      ..color = Colors.greenAccent
      ..style = PaintingStyle.fill;

    final greenPath = Path()
      ..moveTo(size.width / 2, 0) // Punta superior apuntando a los enemigos
      ..lineTo(size.width, size.height * 0.75) // Esquina derecha
      ..lineTo(0, size.height * 0.75) // Esquina izquierda
      ..close();

    canvas.drawPath(greenPath, greenPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}