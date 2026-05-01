import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/habit.dart';
import '../constants/app_constants.dart';
import '../utils/greeting_util.dart';
import '../widgets/glow_orb.dart';
import '../widgets/progress_card.dart';
import '../widgets/habit_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/add_habit_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  // Data awal (mock data)[cite: 4]
  final List<Habit> _habits = [
    Habit(
      id: '1',
      name: 'Meditasi Pagi',
      color: const Color(0xFF6C63FF),
      icon: Icons.self_improvement_rounded,
      createdAt: DateTime.now(),
      streak: 7,
    ),
    Habit(
      id: '2',
      name: 'Belajar Flutter',
      color: const Color(0xFF00C9FF),
      icon: Icons.code_rounded,
      createdAt: DateTime.now(),
      streak: 3,
    ),
  ];

  late final AnimationController _headerAnimController;
  late final Animation<double>   _headerFadeAnim;

  @override
  void initState() {
    super.initState();
    _headerAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _headerFadeAnim = CurvedAnimation(
      parent: _headerAnimController,
      curve: Curves.easeOut,
    );
    _headerAnimController.forward();
  }

  @override
  void dispose() {
    _headerAnimController.dispose();
    super.dispose();
  }

  // ── Computed Properties ──
  int    get _doneCount => _habits.where((h) => h.isDone).length;
  double get _progress  => _habits.isEmpty ? 0 : _doneCount / _habits.length;

  // ── Actions (Logika State) ──

  void _toggleHabit(String id) {
    setState(() {
      final habit = _habits.firstWhere((h) => h.id == id);
      habit.isDone = !habit.isDone;
      if (habit.isDone) habit.streak++;
    });
    HapticFeedback.lightImpact();
  }

  void _deleteHabit(String id) {
    final habit = _habits.firstWhere((h) => h.id == id);
    setState(() => _habits.removeWhere((h) => h.id == id));
    HapticFeedback.mediumImpact();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${habit.name} dihapus'),
        backgroundColor: AppColors.surface,
        action: SnackBarAction(
          label: 'Urungkan',
          textColor: AppColors.primary,
          onPressed: () => setState(() => _habits.add(habit)),
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // Fungsi untuk Menambah Habit Baru[cite: 2, 4]
  void _showAddHabitDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddHabitSheet(
        onSave: (name, color, icon) { // Menggunakan onSave sesuai widget baru
          setState(() {
            _habits.add(Habit(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              name: name,
              color: color,
              icon: icon,
              createdAt: DateTime.now(),
            ));
          });
        },
      ),
    );
  }

  // Fungsi untuk Mengedit Habit[cite: 2, 4]
  void _showEditHabitDialog(Habit habit) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddHabitSheet(
        habit: habit, // Mengirim data lama untuk diedit[cite: 2]
        onSave: (name, color, icon) {
          setState(() {
            habit.name = name;
            habit.color = color;
            habit.icon = icon;
          });
        },
      ),
    );
  }

  // ── Build UI ──

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          _buildBackground(),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 28),
                _buildProgressSection(),
                const SizedBox(height: 28),
                _buildSectionLabel(),
                const SizedBox(height: 16),
                _buildHabitList(),
              ],
            ),
          ),
          _buildFAB(),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    return Stack(children: [
      Positioned(top: -80, right: -60, child: GlowOrb(color: AppColors.primary, size: 250)),
      Positioned(top: 200, left: -80, child: GlowOrb(color: const Color(0xFF00C9FF), size: 180)),
    ]);
  }

  Widget _buildHeader() {
    return FadeTransition(
      opacity: _headerFadeAnim,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${GreetingUtil.greeting} 👋', style: const TextStyle(color: AppColors.textMuted, fontSize: 14)),
                const SizedBox(height: 4),
                const Text('HabitFlow', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w700)),
              ],
            ),
            _buildAddButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildAddButton() => GestureDetector(onTap: _showAddHabitDialog, child: _smallFABIcon());

  Widget _smallFABIcon() => Container(
    width: 48, height: 48,
    decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [AppColors.primary, AppColors.primaryAlt]),
      borderRadius: BorderRadius.circular(16),
    ),
    child: const Icon(Icons.add_rounded, color: Colors.white, size: 26),
  );

  Widget _buildProgressSection() => FadeTransition(
    opacity: _headerFadeAnim,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: ProgressCard(done: _doneCount, total: _habits.length, progress: _progress),
    ),
  );

  Widget _buildSectionLabel() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Habit Hari Ini', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
        Text('${_habits.length} habit', style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
      ],
    ),
  );

  Widget _buildHabitList() {
    if (_habits.isEmpty) return Expanded(child: EmptyState(onAdd: _showAddHabitDialog));

    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 100),
        itemCount: _habits.length,
        itemBuilder: (context, index) {
          final habit = _habits[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GestureDetector(
              onLongPress: () => _showEditHabitDialog(habit), // Tekan lama untuk edit[cite: 4]
              child: HabitCard(
                key: ValueKey(habit.id),
                habit: habit,
                index: index,
                onToggle: () => _toggleHabit(habit.id),
                onDelete: () => _deleteHabit(habit.id),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFAB() => Positioned(
    bottom: 30, left: 0, right: 0,
    child: Center(
      child: GestureDetector(
        onTap: _showAddHabitDialog,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [AppColors.primary, AppColors.primaryAlt]),
            borderRadius: BorderRadius.circular(50),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.add_rounded, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text('Tambah Habit', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    ),
  );
}