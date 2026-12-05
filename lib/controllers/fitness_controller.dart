
import 'package:flutter/material.dart';
//import 'package:material_ui/material_ui.dart';

import 'package:get/get.dart';

class FitnessController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final RxBool isDark = true.obs;

  final int steps = 8246;
  final int stepGoal = 10000;

  final int activeMinutes = 48;
  final int activeMinutesGoal = 60;

  final int calories = 386;
  final int caloriesGoal = 500;

  final double distance = 6.2;
  final double distanceGoal = 8.0;

  void changePage(int index) {
    selectedIndex.value = index;
  }

  void toggleTheme() {
    isDark.value = !isDark.value;
    Get.changeThemeMode(isDark.value ? ThemeMode.dark : ThemeMode.light);
  }
}
