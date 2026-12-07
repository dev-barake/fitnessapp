import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:get/get.dart';

import '../controllers/fitness_controller.dart';
import '../core/theme/app_theme.dart';

class WorkoutSessionScreen extends StatelessWidget {
  final bool summaryOnly;
  const WorkoutSessionScreen({super.key, this.summaryOnly = false});

  String _duration(Duration value) =>
      '${value.inMinutes.toString().padLeft(2, '0')}:${(value.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FitnessController>();
    return Scaffold(
      appBar: AppBar(
        title: Text(summaryOnly ? 'Workout complete' : 'Workout in progress'),
      ),
      body: Obx(() {
        final type = controller.activeWorkout.value ?? WorkoutType.walking;
        final location = controller.workoutLocation.value;
        final points = controller.routePoints.toList();
        final record = controller.workoutHistory.isEmpty
            ? null
            : controller.workoutHistory.first;
        final elapsed = summaryOnly && record != null
            ? record.duration
            : controller.workoutElapsed.value;
        final distance = summaryOnly && record != null
            ? record.distanceKm
            : controller.workoutDistance.value;
        final calories = summaryOnly && record != null
            ? record.calories
            : controller.estimatedWorkoutCalories;
        final steps = summaryOnly && record != null
            ? record.steps
            : controller.workoutSteps.value;

        return Column(
          children: [
            if (type != WorkoutType.strength && location != null)
              Expanded(
                flex: 5,
                child: FlutterMap(
                  options: MapOptions(
                    initialCenter: location,
                    initialZoom: 16,
                    interactionOptions: const InteractionOptions(
                      flags: InteractiveFlag.all,
                    ),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      maxZoom: 19,
                      userAgentPackageName: 'com.example.fitness',
                    ),
                    CurrentLocationLayer(),
                    if (points.length > 1)
                      PolylineLayer(
                        polylines: [
                          Polyline(
                            points: points,
                            color: AppTheme.primary,
                            strokeWidth: 6,
                          ),
                        ],
                      ),
                    if (points.isNotEmpty)
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: points.first,
                            width: 42,
                            height: 42,
                            child: const Icon(
                              Icons.flag_circle,
                              color: AppTheme.green,
                              size: 34,
                            ),
                          ),
                        ],
                      ),
                    const RichAttributionWidget(
                      attributions: [
                        TextSourceAttribution('OpenStreetMap contributors'),
                      ],
                    ),
                  ],
                ),
              )
            else
              Expanded(
                flex: 5,
                child: Container(
                  color: AppTheme.primary.withValues(alpha: .12),
                  child: Center(
                    child: Icon(type.icon, size: 92, color: AppTheme.primary),
                  ),
                ),
              ),
            Expanded(
              flex: 4,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    type.label,
                    style: Theme.of(context).textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _Metric(label: 'Time', value: _duration(elapsed)),
                      _Metric(
                        label: 'Distance',
                        value: '${distance.toStringAsFixed(2)} km',
                      ),
                      _Metric(label: 'Calories', value: '$calories kcal'),
                    ],
                  ),
                  if (type == WorkoutType.walking) ...[
                    const SizedBox(height: 16),
                    _Metric(label: 'Steps', value: '$steps'),
                  ],
                  const SizedBox(height: 24),
                  if (!summaryOnly)
                    SizedBox(
                      height: 52,
                      child: FilledButton.icon(
                        onPressed: controller.finishWorkout,
                        icon: const Icon(Icons.stop_rounded),
                        label: const Text('Finish workout'),
                      ),
                    )
                  else
                    SizedBox(
                      height: 52,
                      child: OutlinedButton(
                        onPressed: Get.back,
                        child: const Text('Done'),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;
  const _Metric({required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11)),
      const SizedBox(height: 4),
      Text(
        value,
        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
      ),
    ],
  );
}
