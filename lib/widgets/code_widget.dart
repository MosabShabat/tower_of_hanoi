import 'package:flutter/material.dart';
import 'package:tower_of/controller/tower_of_controller.dart';
import 'package:tower_of/widgets/animated_code_line_widget.dart';

Widget codeWidget(TowerOfController c) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFF1E293B),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFF334155)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '// Tower of Hanoi - Live Execution',
          style: TextStyle(
            color: Color(0xFF4ADE80),
            fontFamily: 'Courier',
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        animatedCodeLine(c, 0, 'if (n == 0) return;'),
        animatedCodeLine(c, 1, 'solve(n-1, from, via, to);'),
        animatedCodeLine(c, 2, 'move(from, to);'),
        animatedCodeLine(c, 3, 'solve(n-1, via, to, from);'),
      ],
    ),
  );
}
