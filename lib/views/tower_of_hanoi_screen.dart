import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/tower_of_controller.dart';
import '../widgets/list_of_widget.dart';

class TowerOfHanoiScreen extends StatelessWidget {
  const TowerOfHanoiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TowerOfController>(
      init: TowerOfController(),
      builder: (c) {
        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: Column(children: screenListWidget(c, context)),
              ),
            ),
          ),
        );
      },
    );
  }
}
