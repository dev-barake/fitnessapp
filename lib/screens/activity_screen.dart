import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/fitness_controller.dart';
import '../core/theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/weekly_activity_chart.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FitnessController>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeading(
            title: 'Activity',
            subtitle: 'Understand your fitness progress',
          ),
          const SizedBox(height: 25),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'TODAY\'S STEPS',
                  style: TextStyle(color: Colors.grey, fontSize: 11),
                ),
                const SizedBox(height: 8),
                Text(
                  '${controller.steps}',
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: controller.steps / controller.stepGoal,
                    minHeight: 9,
                    backgroundColor: Colors.grey.withValues(alpha: 0.15),
                    color: AppTheme.primary,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  '${controller.stepGoal - controller.steps} steps remaining to reach your goal',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),
          sectionTitle(context, 'Activity breakdown', 'TODAY'),
          const SizedBox(height: 14),

          StatCard(
            title: 'Distance',
            value: '${controller.distance}',
            unit: 'km',
            icon: Icons.route_rounded,
            color: AppTheme.purple,
            progress: controller.distance / controller.distanceGoal,
          ),
          const SizedBox(height: 12),
          StatCard(
            title: 'Calories burned',
            value: '${controller.calories}',
            unit: 'kcal',
            icon: Icons.local_fire_department_rounded,
            color: AppTheme.orange,
            progress: controller.calories / controller.caloriesGoal,
          ),
          const SizedBox(height: 12),
          StatCard(
            title: 'Active minutes',
            value: '${controller.activeMinutes}',
            unit: 'min',
            icon: Icons.timer_outlined,
            color: AppTheme.green,
            progress: controller.activeMinutes / controller.activeMinutesGoal,
          ),

          const SizedBox(height: 25),
          sectionTitle(context, 'Weekly trend', '7 DAYS'),
          const SizedBox(height: 14),
          const WeeklyActivityChart(),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// WORKOUTS SCREEN
// --------------------------------------------------
