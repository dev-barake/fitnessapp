import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:latlong2/latlong.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart' as geo;
import 'package:location/location.dart';
import 'package:pedometer/pedometer.dart';

import '../screens/workout_session_screen.dart';

enum WorkoutType { walking, running, cycling, strength }

enum WorkoutTarget { time, distance }

extension WorkoutTypeLabel on WorkoutType {
  String get label => switch (this) {
    WorkoutType.walking => 'Walking',
    WorkoutType.running => 'Running',
    WorkoutType.cycling => 'Cycling',
    WorkoutType.strength => 'Strength training',
  };

  IconData get icon => switch (this) {
    WorkoutType.walking => Icons.directions_walk_rounded,
    WorkoutType.running => Icons.directions_run_rounded,
    WorkoutType.cycling => Icons.directions_bike_rounded,
    WorkoutType.strength => Icons.fitness_center_rounded,
  };
}

class WorkoutRecord {
  final WorkoutType type;
  final DateTime startedAt;
  final Duration duration;
  final double distanceKm;
  final int calories;
  final int steps;
  final List<LatLng> route;

  const WorkoutRecord({
    required this.type,
    required this.startedAt,
    required this.duration,
    required this.distanceKm,
    required this.calories,
    required this.steps,
    required this.route,
  });
}

class FitnessController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final RxBool isDark = true.obs;

  final int stepGoal = 10000;
  final double distanceGoal = 8.0;
  final int activeMinutesGoal = 60;
  final int caloriesGoal = 500;

  final RxDouble distance = 6.2.obs;
  final RxInt activeMinutes = 48.obs;
  final RxInt calories = 386.obs;
  final RxInt steps = 8246.obs;
  final double weightKg;
  final double heightCm;

  final RxBool isWorkoutActive = false.obs;
  final Rx<WorkoutType?> activeWorkout = Rx<WorkoutType?>(null);
  final Rx<WorkoutTarget> workoutTarget = WorkoutTarget.time.obs;
  final RxDouble targetValue = 30.0.obs;
  final Rx<Duration> workoutElapsed = Duration.zero.obs;
  final RxDouble workoutDistance = 0.0.obs;
  final RxInt workoutSteps = 0.obs;
  final RxString selectedArea = 'Current location'.obs;
  final Rx<LatLng?> workoutLocation = Rx<LatLng?>(null);
  final RxList<LatLng> routePoints = <LatLng>[].obs;
  final RxList<WorkoutRecord> workoutHistory = <WorkoutRecord>[].obs;

  final Location _location = Location();
  StreamSubscription<StepCount>? _stepSubscription;
  StreamSubscription<PedestrianStatus>? _statusSubscription;
  StreamSubscription<LocationData>? _locationSubscription;
  Timer? _timer;
  int? _firstStepCount;
  LatLng? _lastLocation;
  DateTime? _startedAt;

  FitnessController({this.weightKg = 70.0, this.heightCm = 174.0});

  double get strideLength => heightCm * 0.413 / 100;
  bool get isOutdoorWorkout => activeWorkout.value != WorkoutType.strength;
  int get estimatedWorkoutCalories =>
      (_metFor(activeWorkout.value ?? WorkoutType.walking) *
              3.5 *
              weightKg /
              200 *
              workoutElapsed.value.inMinutes)
          .round();

  @override
  void onInit() {
    super.onInit();
    initPedometer();
  }

  @override
  void onClose() {
    _timer?.cancel();
    _stepSubscription?.cancel();
    _statusSubscription?.cancel();
    _locationSubscription?.cancel();
    super.onClose();
  }

  void changePage(int index) => selectedIndex.value = index;

  void toggleTheme() {
    isDark.value = !isDark.value;
    Get.changeThemeMode(isDark.value ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> initPedometer() async {
    try {
      _stepSubscription = Pedometer.stepCountStream.listen(onStepCount);
      _statusSubscription = Pedometer.pedestrianStatusStream.listen((_) {});
    } catch (_) {
      // Sensors are optional; GPS and manual strength timing still work.
    }
  }

  void onStepCount(StepCount event) {
    if (!isWorkoutActive.value || activeWorkout.value != WorkoutType.walking) {
      return;
    }
    _firstStepCount ??= event.steps;
    final current = math.max(0, event.steps - _firstStepCount!);
    workoutSteps.value = current;
    steps.value = current;
    workoutDistance.value = current * strideLength / 1000;
    _recalculateLiveStats();
  }

  Future<bool> selectCurrentArea() async {
    if (!await _location.serviceEnabled() &&
        !await _location.requestService()) {
      return false;
    }
    var permission = await _location.hasPermission();
    if (permission == PermissionStatus.denied) {
      permission = await _location.requestPermission();
    }
    if (permission != PermissionStatus.granted &&
        permission != PermissionStatus.grantedLimited) {
      return false;
    }

    final data = await _location.getLocation();
    final point = _pointFrom(data);
    if (point == null) return false;
    workoutLocation.value = point;
    selectedArea.value = 'Current location';
    await _reverseGeocode(point);
    return true;
  }

  Future<void> _reverseGeocode(LatLng point) async {
    try {
      final response = await http.get(
        Uri.https('nominatim.openstreetmap.org', '/reverse', {
          'format': 'jsonv2',
          'lat': point.latitude.toString(),
          'lon': point.longitude.toString(),
          'zoom': '14',
        }),
        headers: const {
          'User-Agent': 'PulseFitness/0.1 (workout map)',
          'Accept-Language': 'en',
        },
      );
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body) as Map<String, dynamic>;
        final displayName = body['display_name'] as String?;
        if (displayName != null && displayName.isNotEmpty) {
          selectedArea.value = displayName.split(',').take(2).join(',');
        }
      }
    } catch (_) {
      // The GPS location remains usable if geocoding is unavailable.
    }
  }

  LatLng? _pointFrom(LocationData data) {
    return LatLng(data.latitude, data.longitude);
  }

  void configureWorkout({
    required WorkoutType type,
    required WorkoutTarget target,
    required double value,
  }) {
    activeWorkout.value = type;
    workoutTarget.value = target;
    targetValue.value = value;
  }

  Future<bool> startWorkout() async {
    if (isOutdoorWorkout && workoutLocation.value == null) {
      await selectCurrentArea();
    }
    if (isOutdoorWorkout && workoutLocation.value == null) return false;

    isWorkoutActive.value = true;
    _startedAt = DateTime.now();
    workoutElapsed.value = Duration.zero;
    workoutDistance.value = 0;
    workoutSteps.value = 0;
    routePoints.clear();
    _firstStepCount = null;
    _lastLocation = null;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      workoutElapsed.value = DateTime.now().difference(_startedAt!);
      _recalculateLiveStats();
      if (workoutTarget.value == WorkoutTarget.time &&
          workoutElapsed.value.inSeconds >= targetValue.value * 60) {
        finishWorkout();
      }
    });

    if (isOutdoorWorkout) {
      await _location.changeSettings(
        accuracy: LocationAccuracy.high,
        interval: 1000,
        distanceFilter: 5,
      );
      _locationSubscription = _location.onLocationChanged.listen(_onLocation);
    }
    return true;
  }

  void _onLocation(LocationData data) {
    final point = _pointFrom(data);
    if (point == null) return;
    workoutLocation.value = point;
    routePoints.add(point);
    if (_lastLocation != null) {
      workoutDistance.value +=
          geo.Distance().as(
            geo.LengthUnit.Meter,
            geo.LatLng(_lastLocation!.latitude, _lastLocation!.longitude),
            geo.LatLng(point.latitude, point.longitude),
          ) /
          1000;
    }
    _lastLocation = point;
    _recalculateLiveStats();
    if (workoutTarget.value == WorkoutTarget.distance &&
        workoutDistance.value >= targetValue.value) {
      finishWorkout();
    }
  }

  void _recalculateLiveStats() {
    activeMinutes.value = workoutElapsed.value.inMinutes;
    distance.value = workoutDistance.value;
    calories.value = estimatedWorkoutCalories;
  }

  void finishWorkout() {
    if (!isWorkoutActive.value) return;
    final type = activeWorkout.value ?? WorkoutType.walking;
    final record = WorkoutRecord(
      type: type,
      startedAt: _startedAt ?? DateTime.now(),
      duration: workoutElapsed.value,
      distanceKm: workoutDistance.value,
      calories: estimatedWorkoutCalories,
      steps: workoutSteps.value,
      route: List.unmodifiable(routePoints),
    );
    workoutHistory.insert(0, record);
    isWorkoutActive.value = false;
    _timer?.cancel();
    _locationSubscription?.cancel();
    _locationSubscription = null;
    Get.off(() => const WorkoutSessionScreen(summaryOnly: true));
  }

  // Kept as a routing adapter seam. OSM live traces use raw GPS points;
  // an OSRM/Valhalla adapter can use this package later for encoded routes.
  List<LatLng> decodeProviderPolyline(List<PointLatLng> points) => points
      .map((point) => LatLng(point.latitude, point.longitude))
      .toList(growable: false);

  double _metFor(WorkoutType type) => switch (type) {
    WorkoutType.walking => 3.5,
    WorkoutType.running => 8.3,
    WorkoutType.cycling => 7.5,
    WorkoutType.strength => 5.0,
  };
}
