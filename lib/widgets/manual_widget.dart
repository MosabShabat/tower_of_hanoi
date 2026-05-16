import 'package:flutter/material.dart';
import 'package:tower_of/controller/tower_of_controller.dart';

Widget manualWidget(TowerOfController c) {
  return Column(
    children: [
      Text(
        'Moves: ${c.currentMove}   |   اضغط عمود للاختيار ثم عمود آخر للوضع',
        textAlign: TextAlign.center,
        style: const TextStyle(color: Color(0xFF64748B), fontSize: 12),
      ),
      const SizedBox(height: 6),
      TextButton(
        onPressed: () => c.initGame(c.numDisks),
        child: const Text(
          '↺ Reset',
          style: TextStyle(color: Color(0xFF94A3B8)),
        ),
      ),
    ],
  );
}
