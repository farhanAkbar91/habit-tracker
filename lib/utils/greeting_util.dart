class GreetingUtil {
  GreetingUtil._();

  static String get greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Selamat Pagi';
    if (hour < 17) return 'Selamat Siang';
    return 'Selamat Malam';
  }

  static String progressMotivation(double progress, int total) {
    if (total == 0)      return 'Mulai hari ini! 🌟';
    if (progress == 0)   return 'Ayo mulai! Kamu bisa! 💪';
    if (progress < 0.5)  return 'Terus semangat! 🔥';
    if (progress < 1.0)  return 'Hampir selesai! ⚡';
    return 'Luar biasa! Semua selesai! 🎉';
  }
}
