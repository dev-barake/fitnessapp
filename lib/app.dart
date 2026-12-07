//import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'controllers/fitness_controller.dart';
import 'core/theme/app_theme.dart';
import 'screens/main_screen.dart';

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FitnessController>();

    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Pulse Fitness',
        themeMode: controller.isDark.value ? ThemeMode.dark : ThemeMode.light,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        home: const MainScreen(),
      ),
    );
  }
}

// --------------------------------------------------
// THEME
