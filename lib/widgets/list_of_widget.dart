import 'package:flutter/material.dart';
import '../controller/tower_of_controller.dart';
import 'build_peg_widget.dart';
import 'choose_the_mode_widget.dart';
import 'code_widget.dart';
import 'manual_widget.dart';
import 'select_number_widget.dart';
import 'control_bottoms_widget.dart';
import 'speed_widget.dart';
import 'top_title_widget.dart';
import 'won_widget.dart';

List<Widget> screenListWidget(TowerOfController c, BuildContext context) {
  return [
    // ── العنوان ──
    topTitleWidget(c),

    const SizedBox(height: 16),

    // ── اختيار عدد الأقراص ──
    selectNumberWidget(c),

    const SizedBox(height: 12),

    // ── اختيار الوضع ──
    chooseTheModeWidget(c),

    const SizedBox(height: 12),

    // ── أزرار التحكم (Auto) ──
    if (c.mode == 'auto') ...[
      controlBottomsWidget(c),
      const SizedBox(height: 8),
      speedWidget(c),
    ],

    // ── تعليمات Manual ──
    if (c.mode == 'manual') ...[manualWidget(c)],

    // ── رسالة الفوز ──
    if (c.isWon) ...[wonWidget(c)],

    const SizedBox(height: 16),

    // ── الأعمدة ──
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: ['A', 'B', 'C'].map((p) => buildPeg(context, c, p)).toList(),
    ),

    const SizedBox(height: 24),

    // ── الكود (Animated) ──
    codeWidget(c),
  ];
}
