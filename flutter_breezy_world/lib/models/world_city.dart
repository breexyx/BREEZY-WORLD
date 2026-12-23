import 'package:flutter/material.dart';

class WorldCity {
  final String id;
  final String city;
  final String country;
  final String timeZone;
  final bool isPrimary;
  final Color accent;

  const WorldCity({
    required this.id,
    required this.city,
    required this.country,
    required this.timeZone,
    this.isPrimary = false,
    required this.accent,
  });
}
