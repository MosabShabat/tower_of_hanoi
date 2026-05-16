import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TowerOfController extends GetxController {
  final Map<String, GlobalKey> pegKeys = {
    'A': GlobalKey(),
    'B': GlobalKey(),
    'C': GlobalKey(),
  };

  int activeCodeLine = 0;

  int numDisks = 5;
  Map<String, List<int>> pegs = {};
  List<List<String>> moves = [];

  int currentMove = 0;
  bool isPlaying = false;
  int speedMs = 500;

  String mode = 'auto';
  String? selectedPeg;

  Timer? timer;
  Timer? codeTimer;

  final Map<int, Color> diskColors = {
    1: Color(0xFFFFD700),
    2: Color(0xFFFF8C00),
    3: Color(0xFF4CAF50),
    4: Color(0xFF2196F3),
    5: Color(0xFF9C27B0),
    6: Color(0xFFE91E63),
    7: Color(0xFF00BCD4),
  };

  bool get isWon => pegs['C']!.length == numDisks;
  int get totalMoves => (1 << numDisks) - 1;

  @override
  void onInit() {
    super.onInit();
    initGame(numDisks);
  }

  void initGame(int n) {
    _startCodeAnimation();
    timer?.cancel();

    numDisks = n;
    pegs = {'A': List.generate(n, (i) => n - i), 'B': [], 'C': []};

    moves = _generateSolution(n, 'A', 'C', 'B');
    currentMove = 0;
    isPlaying = false;
    selectedPeg = null;

    update();
  }

  List<List<String>> _generateSolution(
    int n,
    String from,
    String to,
    String via,
  ) {
    List<List<String>> result = [];

    void solve(int n, String f, String t, String v) {
      if (n == 0) return;
      solve(n - 1, f, v, t);
      result.add([f, t]);
      solve(n - 1, v, t, f);
    }

    solve(n, from, to, via);
    return result;
  }

  void startAuto() {
    _startCodeAnimation();

    if (currentMove >= moves.length) return;

    timer?.cancel();
    isPlaying = true;
    update();

    timer = Timer.periodic(Duration(milliseconds: speedMs), (t) {
      if (currentMove >= moves.length) {
        t.cancel();
        isPlaying = false;
        update();
        return;
      }

      final move = moves[currentMove];
      _move(move[0], move[1]);

      currentMove++;
      update();
    });
  }

  void pause() {
    timer?.cancel();
    isPlaying = false;
    update();
  }

  void _move(String from, String to) {
    final disk = pegs[from]!.removeLast();
    pegs[to]!.add(disk);
  }

  void handlePegTap(String peg, BuildContext context) {
    if (mode != 'manual') return;

    if (selectedPeg == null) {
      if (pegs[peg]!.isEmpty) return;
      selectedPeg = peg;
    } else {
      if (selectedPeg == peg) {
        selectedPeg = null;
        update();
        return;
      }

      final fromTop = pegs[selectedPeg!]!.last;
      final toTop = pegs[peg]!.isEmpty ? 999 : pegs[peg]!.last;

      if (fromTop < toTop) {
        _move(selectedPeg!, peg);
        currentMove++;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Invalid Move'),
            backgroundColor: Colors.red,
          ),
        );
      }

      selectedPeg = null;
    }

    update();
  }

  void _startCodeAnimation() {
    codeTimer?.cancel();
    activeCodeLine = 0;

    codeTimer = Timer.periodic(Duration(milliseconds: 800), (t) {
      if (activeCodeLine >= 4) {
        t.cancel();
        return;
      }
      activeCodeLine++;
      update();
    });
  }
}
