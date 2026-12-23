import 'package:flutter/material.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'navigation/breezy_shell.dart';
import 'state/breezy_controller.dart';
import 'theme/breezy_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  tz_data.initializeTimeZones();
  final controller = BreezyController();
  runApp(BreezyWorldApp(controller: controller));
}

class BreezyWorldApp extends StatelessWidget {
  final BreezyController controller;
  const BreezyWorldApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BREEZY WORLD',
      debugShowCheckedModeBanner: false,
      theme: BreezyTheme.build(),
      home: BreezyShell(controller: controller),
    );
  }
}
