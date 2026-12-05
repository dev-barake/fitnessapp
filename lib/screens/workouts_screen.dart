import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class WorkoutsScreen extends StatelessWidget {
  const WorkoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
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
                  'Choose an activity and start working towards your goals.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: () {
                    Get.snackbar(
                      'Coming soon',
                      'Workout tracking will be added in the next stage.',
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.primary,
                  ),
                  child: const Text('Start workout'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),
          sectionTitle(context, 'Workout categories', 'EXPLORE'),
          const SizedBox(height: 15),

          const WorkoutCategory(
            icon: Icons.directions_walk_rounded,
            title: 'Walking',
            subtitle: 'Track your outdoor walks',
            color: AppTheme.green,
          ),
          const WorkoutCategory(
            icon: Icons.directions_run_rounded,
            title: 'Running',
            subtitle: 'Track distance and pace',
            color: AppTheme.orange,
          ),
          const WorkoutCategory(
            icon: Icons.fitness_center_rounded,
            title: 'Strength training',
            subtitle: 'Build strength and endurance',
            color: AppTheme.purple,
          ),
          const WorkoutCategory(
            icon: Icons.directions_bike_rounded,
            title: 'Cycling',
            subtitle: 'Track your cycling sessions',
            color: AppTheme.primary,
          ),

          const SizedBox(height: 25),
          sectionTitle(context, 'Recent workouts', 'HISTORY'),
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
    );
  }
}

// --------------------------------------------------
// PROFILE SCREEN
// --------------------------------------------------
