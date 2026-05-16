import 'package:flutter/material.dart';
import 'package:tower_of/controller/tower_of_controller.dart';

Widget speedWidget(TowerOfController c) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Text(
        'Speed  ',
        style: TextStyle(color: Color(0xFF64748B), fontSize: 12),
      ),
      SizedBox(
        width: 140,
        child: Slider(
          value: (1100 - c.speedMs).toDouble(),
          min: 100,
          max: 1000,
          divisions: 9,
          activeColor: const Color(0xFF4ADE80),
          onChanged: (v) {
            c.speedMs = 1100 - v.toInt();
            c.update();
            if (c.isPlaying) {
              c.pause();
              c.startAuto();
            }
          },
        ),
      ),
    ],
  );
}
