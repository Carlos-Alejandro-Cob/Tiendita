import 'package:flutter/material.dart';

class CoinDisplay extends StatelessWidget {
  final int coins;

  const CoinDisplay({
    super.key,
    required this.coins,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: const Color(0xFF8B6914),
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFFB8860B),
              width: 1.0,
            ),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          '$coins',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
      ],
    );
  }
}

