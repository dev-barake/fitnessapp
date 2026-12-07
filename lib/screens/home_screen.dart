import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/fitness_controller.dart';
import '../core/theme/app_theme.dart';
import '../widgets/activity_rings_painter.dart';
import '../widgets/common_widgets.dart';
import '../widgets/weekly_activity_chart.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FitnessController>();
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return Obx(
      () => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GOOD MORNING',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Your daily activity',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.notifications_none_rounded),
                ),
              ],
            ),

            const SizedBox(height: 26),

            // DATE
            Row(
              children: [
                const Icon(
                  Icons.calendar_today_rounded,
                  size: 15,
                  color: AppTheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  _today(),
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
                ),
                const Spacer(),
                const Text(
                  'TODAY',
                  style: TextStyle(
                    color: AppTheme.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 22),

            // ACTIVITY RINGS
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                children: [
                  const Text(
                    'ACTIVITY OVERVIEW',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: 270,
                    height: 270,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CustomPaint(
                          size: const Size(270, 270),
                          painter: ActivityRingsPainter(
                            stepsProgress:
                                controller.steps / controller.stepGoal,
                            minutesProgress:
                                controller.activeMinutes /
                                controller.activeMinutesGoal,
                            caloriesProgress:
                                controller.calories / controller.caloriesGoal,
                            distanceProgress:
                                controller.distance / controller.distanceGoal,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.directions_walk_rounded,
                              color: AppTheme.primary,
                              size: 25,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              '${controller.steps}',
                              style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w900,
                                color: textColor,
                              ),
                            ),
                            const Text(
                              'STEPS',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 11,
                                letterSpacing: 2,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 18,
                    runSpacing: 12,
                    children: [
                      RingLegend(color: AppTheme.primary, label: 'Steps'),
                      RingLegend(color: AppTheme.green, label: 'Active time'),
                      RingLegend(color: AppTheme.orange, label: 'Calories'),
                      RingLegend(color: AppTheme.purple, label: 'Distance'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            sectionTitle(context, 'Your statistics', 'DAILY'),
            const SizedBox(height: 14),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 13,
              crossAxisSpacing: 13,
              childAspectRatio: 1.55,
              children: [
                StatCard(
                  title: 'Distance',
                  value: '${controller.distance}',
                  unit: 'km',
                  icon: Icons.route_rounded,
                  color: AppTheme.purple,
                  progress: controller.distance / controller.distanceGoal,
                ),
                StatCard(
                  title: 'Calories',
                  value: '${controller.calories}',
                  unit: 'kcal',
                  icon: Icons.local_fire_department_rounded,
                  color: AppTheme.orange,
                  progress: controller.calories / controller.caloriesGoal,
                ),
                StatCard(
                  title: 'Active minutes',
                  value: '${controller.activeMinutes}',
                  unit: 'min',
                  icon: Icons.timer_outlined,
                  color: AppTheme.green,
                  progress:
                      controller.activeMinutes / controller.activeMinutesGoal,
                ),
                StatCard(
                  title: 'Step goal',
                  value:
                      '${(controller.steps / controller.stepGoal * 100).round()}',
                  unit: '%',
                  icon: Icons.flag_outlined,
                  color: AppTheme.primary,
                  progress: controller.steps / controller.stepGoal,
                ),
              ],
            ),

            const SizedBox(height: 28),

            sectionTitle(context, 'Weekly activity', 'LAST 7 DAYS'),
            const SizedBox(height: 15),
            const WeeklyActivityChart(),

            const SizedBox(height: 28),

            sectionTitle(context, 'Recent activity', 'VIEW ALL'),
            const SizedBox(height: 14),
            const ActivityTile(
              icon: Icons.directions_walk_rounded,
              title: 'Morning walk',
              subtitle: 'Today • 7:30 AM',
              value: '2.4 km',
              color: AppTheme.green,
            ),
            const ActivityTile(
              icon: Icons.fitness_center_rounded,
              title: 'Strength training',
              subtitle: 'Yesterday • 6:00 PM',
              value: '35 min',
              color: AppTheme.purple,
            ),
          ],
        ),
      ),
    );
  }

  String _today() {
    final now = DateTime.now();
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[now.month - 1]} ${now.day}, ${now.year}';
  }
}

// --------------------------------------------------
// ACTIVITY SCREEN
// --------------------------------------------------
