import 'package:flutter/material.dart';

class Habit {
  final String id;
  String name;
  bool isDone;
  Color color;
  IconData icon;
  DateTime createdAt;
  int streak;

  Habit({
    required this.id,
    required this.name,
    this.isDone = false,
    required this.color,
    required this.icon,
    required this.createdAt,
    this.streak = 0,
  });
}
