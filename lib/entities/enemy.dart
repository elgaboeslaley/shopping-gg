import 'package:flutter/material.dart';

class Enemy {
  double x;
  double y;
  double width;
  double height;
  int health;

  Enemy({
    required this.x,
    required this.y,
    this.width = 36,
    this.height = 36,
    this.health = 3,
  });

  Widget render() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "HP: $health",
          style: const TextStyle(
            color: Colors.yellowAccent,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        CustomPaint(
          size: Size(width, height),
          painter: EnemyShipPainter(),
        ),
      ],
    );
  }
}

class EnemyShipPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Cuerpo principal del enemigo (Triángulo Rojo apuntando abajo)
    final bodyPaint = Paint()
      ..color = Colors.redAccent
      ..style = PaintingStyle.fill;

    final bodyPath = Path()
      ..moveTo(0, 0) // Esquina superior izquierda
      ..lineTo(size.width * 0.3, size.height * 0.2)
      ..lineTo(size.width * 0.7, size.height * 0.2)
      ..lineTo(size.width, 0) // Esquina superior derecha
      ..lineTo(size.width / 2, size.height) // Punta inferior que apunta al jugador
      ..close();

    canvas.drawPath(bodyPath, bodyPaint);

    // Núcleo de Energía Enemigo (Detalle Amarillo/Naranja)
    final corePaint = Paint()
      ..color = Colors.yellow
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(size.width / 2, size.height * 0.35),
      size.width * 0.18,
      corePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class Bullet {
  double x;
  double y;
  bool isPlayerBullet;

  Bullet({required this.x, required this.y, required this.isPlayerBullet});

  Widget render() {
    return Container(
      width: 5,
      height: 12,
      decoration: BoxDecoration(
        color: isPlayerBullet ? Colors.cyanAccent : Colors.redAccent,
        borderRadius: BorderRadius.circular(2),
        boxShadow: [
          BoxShadow(
            color: isPlayerBullet ? Colors.cyan : Colors.red,
            blurRadius: 4,
          )
        ],
      ),
    );
  }
}