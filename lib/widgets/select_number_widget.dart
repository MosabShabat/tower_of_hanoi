import 'package:flutter/material.dart';
import 'package:tower_of/controller/tower_of_controller.dart';

Widget selectNumberWidget(TowerOfController c) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Text('Disks: ', style: TextStyle(color: Color(0xFF94A3B8))),
      ...[3, 4, 5, 6, 7].map(
        (n) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: GestureDetector(
            onTap: () => c.initGame(n),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: c.numDisks == n
                    ? const Color(0xFF4ADE80)
                    : const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$n',
                style: TextStyle(
                  color: c.numDisks == n
                      ? const Color(0xFF0F172A)
                      : const Color(0xFF94A3B8),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
