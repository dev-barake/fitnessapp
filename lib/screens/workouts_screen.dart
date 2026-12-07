import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/fitness_controller.dart';
import '../core/theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'workout_setup_screen.dart';

class WorkoutsScreen extends StatelessWidget {
  const WorkoutsScreen({super.key});

  void _open(WorkoutType type) => Get.to(() => WorkoutSetupScreen(type: type));

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FitnessController>();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PageHeading(
            title: 'Workouts',
            subtitle: 'Move better. Get stronger.',
          ),
          const SizedBox(height: 25),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF5478FF), Color(0xFF845BFF)],
              ),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.bolt_rounded, color: Colors.white, size: 30),
                const SizedBox(height: 16),
                const Text(
                  'Ready to move?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Choose an activity, set a target, and start tracking.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: () => _open(WorkoutType.walking),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.primary,
                  ),
                  child: const Text('Start walking'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          sectionTitle(context, 'Workout categories', 'EXPLORE'),
          const SizedBox(height: 15),
          _Category(
            type: WorkoutType.walking,
            subtitle: 'Steps and outdoor route',
            color: AppTheme.green,
            onTap: _open,
          ),
          _Category(
            type: WorkoutType.running,
            subtitle: 'Distance, pace, and route',
            color: AppTheme.orange,
            onTap: _open,
          ),
          _Category(
            type: WorkoutType.strength,
            subtitle: 'Timed strength session',
            color: AppTheme.purple,
            onTap: _open,
          ),
          _Category(
            type: WorkoutType.cycling,
            subtitle: 'Cycling distance and route',
            color: AppTheme.primary,
            onTap: _open,
          ),
          const SizedBox(height: 25),
          sectionTitle(context, 'Recent workouts', 'HISTORY'),
          const SizedBox(height: 14),
          Obx(
            () => controller.workoutHistory.isEmpty
                ? const Text(
                    'Your completed workouts will appear here.',
                    style: TextStyle(color: Colors.grey),
                  )
                : Column(
                    children: controller.workoutHistory
                        .take(5)
                        .map(
                          (record) => ActivityTile(
                            icon: record.type.icon,
                            title: record.type.label,
                            subtitle: '${record.duration.inMinutes} min',
                            value: '${record.distanceKm.toStringAsFixed(2)} km',
                            color: AppTheme.primary,
                          ),
                        )
                        .toList(),
                  ),
          ),
        ],
      ),
    );
  }
}

class _Category extends StatelessWidget {
  final WorkoutType type;
  final String subtitle;
  final Color color;
  final ValueChanged<WorkoutType> onTap;
  const _Category({
    required this.type,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () => onTap(type),
    borderRadius: BorderRadius.circular(18),
    child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: .13),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(type.icon, color: color, size: 23),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  type.label,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 15,
            color: Colors.grey,
          ),
        ],
      ),
    ),
  );
}
