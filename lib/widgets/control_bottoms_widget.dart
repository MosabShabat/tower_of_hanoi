import 'package:flutter/material.dart';
import 'package:tower_of/controller/tower_of_controller.dart';

Widget controlBottomsWidget(TowerOfController c) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      ElevatedButton(
        onPressed: c.currentMove >= c.moves.length
            ? null
            : (c.isPlaying ? c.pause : c.startAuto),
        style: ElevatedButton.styleFrom(
          backgroundColor: c.isPlaying
              ? const Color(0xFFEF4444)
              : const Color(0xFF4ADE80),
          foregroundColor: const Color(0xFF0F172A),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          c.isPlaying ? '⏸ Pause' : '▶ Play',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
      ),
      const SizedBox(width: 12),
      ElevatedButton(
        onPressed: () => c.initGame(c.numDisks),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E293B),
          foregroundColor: const Color(0xFF94A3B8),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: const Text(
          '↺ Reset',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
      ),
    ],
  );
}
