import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../constants/app_constants.dart';

class HabitCard extends StatefulWidget {
  final Habit habit;
  final int index;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const HabitCard({
    super.key,
    required this.habit,
    required this.index,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  State<HabitCard> createState() => _HabitCardState();
}

class _HabitCardState extends State<HabitCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double>  _scaleAnim;
  late final Animation<Offset>  _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400 + widget.index * 80),
    );
    _scaleAnim = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0.06, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final habit = widget.habit;

    return SlideTransition(
      position: _slideAnim,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Dismissible(
          key: ValueKey(habit.id),
          direction: DismissDirection.endToStart,
          onDismissed: (_) => widget.onDelete(),
          background: _buildDismissBackground(),
          child: GestureDetector(
            onTap: widget.onToggle,
            child: _buildCard(habit),
          ),
        ),
      ),
    );
  }

  Widget _buildDismissBackground() {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 24),
      decoration: BoxDecoration(
        color: AppColors.danger,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Icon(Icons.delete_outline_rounded,
          color: Colors.white, size: 26),
    );
  }

  Widget _buildCard(Habit habit) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: habit.isDone
            ? habit.color.withOpacity(0.15)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: habit.isDone
              ? habit.color.withOpacity(0.4)
              : Colors.white.withOpacity(0.06),
          width: 1.5,
        ),
        boxShadow: habit.isDone
            ? [BoxShadow(color: habit.color.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 4))]
            : [],
      ),
      child: Row(
        children: [
          _buildIcon(habit),
          const SizedBox(width: 14),
          Expanded(child: _buildInfo(habit)),
          _buildCheckbox(habit),
        ],
      ),
    );
  }

  Widget _buildIcon(Habit habit) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: habit.color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(habit.icon, color: habit.color, size: 24),
    );
  }

  Widget _buildInfo(Habit habit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 300),
          style: TextStyle(
            color: habit.isDone ? Colors.white.withOpacity(0.5) : Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            decoration: habit.isDone ? TextDecoration.lineThrough : TextDecoration.none,
            decorationColor: Colors.white.withOpacity(0.5),
          ),
          child: Text(habit.name),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(
              Icons.local_fire_department_rounded,
              color: habit.streak > 0 ? const Color(0xFFFA8231) : AppColors.textMuted,
              size: 14,
            ),
            const SizedBox(width: 4),
            Text(
              '${habit.streak} hari berturut',
              style: TextStyle(
                color: habit.streak > 0 ? const Color(0xFFFA8231) : AppColors.textMuted,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCheckbox(Habit habit) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutBack,
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        gradient: habit.isDone
            ? LinearGradient(colors: [habit.color, habit.color.withOpacity(0.7)])
            : null,
        border: habit.isDone
            ? null
            : Border.all(color: Colors.white.withOpacity(0.2), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: habit.isDone
          ? const Icon(Icons.check_rounded, color: Colors.white, size: 18)
          : null,
    );
  }
}
