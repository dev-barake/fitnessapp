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

    return Obx(() {
      final steps = controller.steps.value;
      final distance = controller.distance.value;
      final calories = controller.calories.value;
      final activeMinutes = controller.activeMinutes.value;

      final remainingSteps = controller.stepGoal - steps < 0
          ? 0
          : controller.stepGoal - steps;

      return SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PageHeading(
              title: 'Activity',
              subtitle: 'Understand your fitnessprogress',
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
                    '$steps',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                  const SizedBox(height: 8),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: (steps / controller.stepGoal)
                          .clamp(0.0, 1.0)
                          .toDouble(),
                      minHeight: 9,
                      backgroundColor: Colors.grey.withValues(alpha: 0.15),
                      color: AppTheme.primary,
                    ),
                  ),

                  const SizedBox(height: 9),

                  Text(
                    '$remainingSteps steps remainingto reach your goal',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            sectionTitle(context, 'Activitybreakdown', 'TODAY'),

            const SizedBox(height: 14),

            StatCard(
              title: 'Distance',
              value: distance.toStringAsFixed(2),
              unit: 'km',
              icon: Icons.route_rounded,
              color: AppTheme.purple,
              progress: (distance / controller.distanceGoal)
                  .clamp(0.0, 1.0)
                  .toDouble(),
            ),

            const SizedBox(height: 12),

            StatCard(
              title: 'Calories burned',
              value: '$calories',
              unit: 'kcal',
              icon: Icons.local_fire_department_rounded,
              color: AppTheme.orange,
              progress: (calories / controller.caloriesGoal)
                  .clamp(0.0, 1.0)
                  .toDouble(),
            ),

            const SizedBox(height: 12),

            StatCard(
              title: 'Active minutes',
              value: '$activeMinutes',
              unit: 'min',
              icon: Icons.timer_outlined,
              color: AppTheme.green,
              progress: (activeMinutes / controller.activeMinutesGoal)
                  .clamp(0.0, 1.0)
                  .toDouble(),
            ),

            const SizedBox(height: 25),

            sectionTitle(context, 'Weekly trend', '7DAYS'),

            const SizedBox(height: 14),

            const WeeklyActivityChart(),
          ],
        ),
      );
    });
  }
}
