import 'package:flutter/material.dart';
import 'package:tower_of/controller/tower_of_controller.dart';

Widget topTitleWidget(TowerOfController c) {
  return Column(
    children: [
      const Text(
        'TOWER OF HANOI',
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          letterSpacing: 4,
          color: Color(0xFF4ADE80),
          fontFamily: 'Courier',
        ),
      ),
      const SizedBox(height: 6),
      Text(
        'Move ${c.currentMove} / ${c.totalMoves}',
        style: const TextStyle(color: Color(0xFF64748B), fontSize: 14),
      ),
    ],
  );
}
