import 'package:flutter/material.dart';
import 'package:tower_of/controller/tower_of_controller.dart';

Widget chooseTheModeWidget(TowerOfController c) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: ['auto', 'manual'].map((m) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: GestureDetector(
          onTap: () {
            c.mode = m;
            c.initGame(c.numDisks);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: c.mode == m
                  ? const Color(0xFF818CF8)
                  : const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              m == 'auto' ? '🤖 Auto' : '🖐️ Manual',
              style: TextStyle(
                color: c.mode == m ? Colors.white : const Color(0xFF94A3B8),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    }).toList(),
  );
}
