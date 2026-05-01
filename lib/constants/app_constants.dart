import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const background     = Color(0xFF0F0E1A);
  static const surface        = Color(0xFF1E1D2E);
  static const surfaceAlt     = Color(0xFF252438);
  static const sheetBg        = Color(0xFF1A1929);
  static const primary        = Color(0xFF6C63FF);
  static const primaryAlt     = Color(0xFF9B59B6);
  static const textMuted      = Color(0xFF9B9BB4);
  static const danger         = Color(0xFFFF4757);

  static const habitColors = <Color>[
    Color(0xFF6C63FF),
    Color(0xFFFF6584),
    Color(0xFF43E97B),
    Color(0xFFFA8231),
    Color(0xFF00C9FF),
    Color(0xFFF7B731),
    Color(0xFFE84393),
    Color(0xFF26de81),
  ];
}

class AppIcons {
  AppIcons._();

  static const habitIcons = <IconData>[
    Icons.self_improvement_rounded,
    Icons.fitness_center_rounded,
    Icons.menu_book_rounded,
    Icons.code_rounded,
    Icons.water_drop_rounded,
    Icons.bedtime_rounded,
    Icons.directions_run_rounded,
    Icons.music_note_rounded,
    Icons.brush_rounded,
    Icons.restaurant_rounded,
    Icons.favorite_rounded,
    Icons.lightbulb_rounded,
  ];
}
