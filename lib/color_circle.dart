import 'package:flutter/material.dart';

class ColorCircle extends StatelessWidget {
  final int red;
  final int green;
  final int blue;

  const ColorCircle({
    super.key,
    required this.red,
    required this.green,
    required this.blue,
  });

  @override
  Widget build(BuildContext context) {
    final Color mixedColor = Color.fromRGBO(red, green, blue, 1.0);

    return Column(
      children: [
        Container(
          width: 220,
          height: 220,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: mixedColor,
            boxShadow: [
              BoxShadow(
                color: mixedColor.withOpacity(0.5),
                blurRadius: 24,
                spreadRadius: 6,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.18),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(
              color: Colors.white.withOpacity(0.6),
              width: 4,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.07),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'rgb($red, $green, $blue)',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.black54,
            ),
          ),
        ),
      ],
    );
  }
}