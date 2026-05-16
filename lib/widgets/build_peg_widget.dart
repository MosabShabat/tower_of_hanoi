import 'package:flutter/material.dart';
import '../controller/tower_of_controller.dart';
import 'disk_colors.dart';
import 'floating_disk_widget.dart';

// ─────────────────────────────────────────────
//  بناء العمود الكامل (نفس التصميم الأصلي)
// ─────────────────────────────────────────────
Widget buildPeg(BuildContext context, TowerOfController c, String name) {
  final disks = c.pegs[name]!;
  final isSelected = c.selectedPeg == name;
  final maxDiskWidth = c.numDisks * 12.0;

  double _diskWidth(int disk) {
    const widths = {
      1: 20.0,
      2: 30.0,
      3: 40.0,
      4: 50.0,
      5: 60.0,
      6: 70.0,
      7: 80.0,
    };
    return widths[disk] ?? 80.0;
  }

  return GestureDetector(
    key: c.pegKeys[name],
    onTap: () => c.handlePegTap(name, context),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // القرص العائم عند الاختيار
          if (isSelected && disks.isNotEmpty)
            FloatingDisk(
              disk: disks.last,
              color: diskColors[disks.last] ?? Colors.grey,
              width: disks.last * 18.0,
            )
          else
            const SizedBox(height: 44),

          // العمود مع الأقراص
          SizedBox(
            width: maxDiskWidth,
            height: 300,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                // العصا
                Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 8,
                    height: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: isSelected
                            ? [Colors.white, Colors.grey.shade400]
                            : [
                                const Color(0xFF6B7280),
                                const Color(0xFF374151),
                              ],
                      ),
                    ),
                  ),
                ),
                // الأقراص
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: disks.map((disk) {
                    final w = _diskWidth(disk);
                    return Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: w,
                        height: 25,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: LinearGradient(
                            colors: [
                              diskColors[disk] ?? Colors.grey,
                              (diskColors[disk] ?? Colors.grey).withOpacity(
                                0.7,
                              ),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            '$disk',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          // القاعدة
          Container(
            width: maxDiskWidth + 24,
            height: 14,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(7),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF374151),
                  Color(0xFF6B7280),
                  Color(0xFF374151),
                ],
              ),
            ),
          ),

          const SizedBox(height: 8),

          // اسم العمود
          Text(
            name,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: isSelected
                  ? const Color(0xFFFFD700)
                  : const Color(0xFF9CA3AF),
            ),
          ),
        ],
      ),
    ),
  );
}
