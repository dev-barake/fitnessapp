import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/fitness_controller.dart';
import '../core/theme/app_theme.dart';
import 'workout_session_screen.dart';

class WorkoutSetupScreen extends StatefulWidget {
  final WorkoutType type;
  const WorkoutSetupScreen({super.key, required this.type});

  @override
  State<WorkoutSetupScreen> createState() => _WorkoutSetupScreenState();
}

class _WorkoutSetupScreenState extends State<WorkoutSetupScreen> {
  late WorkoutTarget target;
  late TextEditingController valueController;
  final controller = Get.find<FitnessController>();

  @override
  void initState() {
    super.initState();
    target = widget.type == WorkoutType.strength
        ? WorkoutTarget.time
        : WorkoutTarget.distance;
    valueController = TextEditingController(
      text: target == WorkoutTarget.time ? '30' : '5',
    );
  }

  @override
  void dispose() {
    valueController.dispose();
    super.dispose();
  }

  void _changeTarget(WorkoutTarget value) {
    setState(() {
      target = value;
      valueController.text = value == WorkoutTarget.time ? '30' : '5';
    });
  }

  Future<void> _start() async {
    final value = double.tryParse(valueController.text.trim());
    if (value == null || value <= 0) {
      Get.snackbar('Add a target', 'Enter a target greater than zero.');
      return;
    }
    controller.configureWorkout(
      type: widget.type,
      target: target,
      value: value,
    );
    if (widget.type != WorkoutType.strength) {
      final ready = await controller.selectCurrentArea();
      if (!ready) {
        Get.snackbar(
          'Location needed',
          'Enable location permission to track your route.',
        );
        return;
      }
    }
    if (await controller.startWorkout()) {
      Get.to(() => const WorkoutSessionScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    final outdoor = widget.type != WorkoutType.strength;
    return Scaffold(
      appBar: AppBar(title: Text(widget.type.label)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Icon(widget.type.icon, size: 56, color: AppTheme.primary),
          const SizedBox(height: 14),
          Text(
            'Set up your workout',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            outdoor
                ? 'Choose a target and the area where you will start.'
                : 'Choose how long you want to train.',
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 26),
          SegmentedButton<WorkoutTarget>(
            segments: [
              const ButtonSegment(
                value: WorkoutTarget.time,
                label: Text('Time'),
                icon: Icon(Icons.timer_outlined),
              ),
              if (widget.type != WorkoutType.strength)
                const ButtonSegment(
                  value: WorkoutTarget.distance,
                  label: Text('Distance'),
                  icon: Icon(Icons.route_outlined),
                ),
            ],
            selected: {target},
            onSelectionChanged: (value) => _changeTarget(value.first),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: valueController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: target == WorkoutTarget.time
                  ? 'Target minutes'
                  : 'Target kilometres',
              prefixIcon: Icon(
                target == WorkoutTarget.time
                    ? Icons.timer_outlined
                    : Icons.route_outlined,
              ),
            ),
          ),
          if (outdoor) ...[
            const SizedBox(height: 18),
            Obx(
              () => ListTile(
                tileColor: Theme.of(context).cardColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                leading: const Icon(
                  Icons.location_on_outlined,
                  color: AppTheme.primary,
                ),
                title: const Text('Workout area'),
                subtitle: Text(controller.selectedArea.value),
                trailing: TextButton(
                  onPressed: controller.selectCurrentArea,
                  child: const Text('Use GPS'),
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Your route is collected only while the workout is running.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
          const SizedBox(height: 32),
          SizedBox(
            height: 54,
            child: FilledButton.icon(
              onPressed: _start,
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Start workout'),
            ),
          ),
        ],
      ),
    );
  }
}
