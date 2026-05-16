import 'package:flutter/material.dart';
import 'package:tower_of/controller/tower_of_controller.dart';

Widget wonWidget(TowerOfController c) {
  return Column(
    children: [
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF4ADE80), Color(0xFF22D3EE)],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          '🎉 Solved in ${c.currentMove} moves!',
          style: const TextStyle(
            color: Color(0xFF0F172A),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
    ],
  );
}
