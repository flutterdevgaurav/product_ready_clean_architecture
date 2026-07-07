import 'package:flutter/material.dart';
import 'package:production_ready_app/app.dart';
import 'package:production_ready_app/core/di/injection_container.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setDependencies();

  runApp(const MyApp());
}
