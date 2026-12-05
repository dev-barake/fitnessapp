import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/fitness_controller.dart';
import '../core/theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FitnessController>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeading(
            title: 'Profile',
            subtitle: 'Your personal fitness space',
          ),
          const SizedBox(height: 28),

          Center(
            child: Column(
              children: [
                Container(
                  width: 95,
                  height: 95,
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    size: 55,
                    color: AppTheme.primary,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Fitness Enthusiast',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Your fitness journey starts here',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),
          sectionTitle(context, 'Personal details', ''),
          const SizedBox(height: 12),
          const ProfileTile(
            icon: Icons.monitor_weight_outlined,
            title: 'Weight',
            subtitle: 'Not set',
          ),
          const ProfileTile(
            icon: Icons.height_rounded,
            title: 'Height',
            subtitle: 'Not set',
          ),
          const ProfileTile(
            icon: Icons.flag_outlined,
            title: 'Daily step goal',
            subtitle: '10,000 steps',
          ),

          const SizedBox(height: 25),
          sectionTitle(context, 'Preferences', ''),
          const SizedBox(height: 12),

          Obx(
            () => Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(17),
              ),
              child: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                secondary: Icon(
                  controller.isDark.value
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                  color: AppTheme.primary,
                ),
                title: const Text(
                  'Dark mode',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text(
                  'Switch between light and dark appearance',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
                value: controller.isDark.value,
                activeThumbColor: AppTheme.primary,
                onChanged: (_) => controller.toggleTheme(),
              ),
            ),
          ),

          const SizedBox(height: 12),
          const ProfileTile(
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            subtitle: 'Coming soon',
          ),
          const ProfileTile(
            icon: Icons.info_outline_rounded,
            title: 'About Pulse Fitness',
            subtitle: 'Version 1.0.0',
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// REUSABLE WIDGETS
// --------------------------------------------------
