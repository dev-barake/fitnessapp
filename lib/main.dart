import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app.dart';
import 'controllers/fitness_controller.dart';

void main() {
  Get.put(FitnessController());
  runApp(const FitnessApp());
}
