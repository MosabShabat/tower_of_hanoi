import 'package:flutter/material.dart';
import '../controller/tower_of_controller.dart';

Widget animatedCodeLine(TowerOfController c, int index, String text) {
  final isActive = c.activeCodeLine == index;
  return AnimatedContainer(
    duration: const Duration(milliseconds: 500),
    margin: const EdgeInsets.symmetric(vertical: 4),
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: isActive
          ? const Color(0xFF4ADE80).withOpacity(0.15)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(
        color: isActive ? const Color(0xFF4ADE80) : Colors.transparent,
      ),
      boxShadow: isActive
          ? [
              BoxShadow(
                color: const Color(0xFF4ADE80).withOpacity(0.3),
                blurRadius: 12,
              ),
            ]
          : [],
    ),
    child: AnimatedScale(
      duration: const Duration(milliseconds: 300),
      scale: isActive ? 1.05 : 1.0,
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Courier',
          fontSize: 13,
          color: isActive ? Colors.white : const Color(0xFF94A3B8),
        ),
      ),
    ),
  );
}
