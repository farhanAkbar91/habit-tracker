import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../constants/app_constants.dart';

class AddHabitSheet extends StatefulWidget {
  final Habit? habit; // Tambahkan ini
  final void Function(String name, Color color, IconData icon) onSave; // Ganti nama agar universal[cite: 2]

  const AddHabitSheet({super.key, this.habit, required this.onSave});

  @override
  State<AddHabitSheet> createState() => _AddHabitSheetState();
}

class _AddHabitSheetState extends State<AddHabitSheet> {
  late final TextEditingController _controller; // Pakai late[cite: 2]
  late Color _selectedColor;
  late IconData _selectedIcon;
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    
    // Inisialisasi data: Jika ada habit, pakai data lama. Jika tidak, pakai default[cite: 2, 4].
    _controller = TextEditingController(text: widget.habit?.name ?? '');
    _selectedColor = widget.habit?.color ?? AppColors.primary;
    _selectedIcon = widget.habit?.icon ?? Icons.self_improvement_rounded;
    _isValid = _controller.text.trim().isNotEmpty;

    _controller.addListener(() {
      setState(() => _isValid = _controller.text.trim().isNotEmpty);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_isValid) return;
    // Panggil onSave (bisa untuk tambah atau edit)[cite: 2]
    widget.onSave(_controller.text.trim(), _selectedColor, _selectedIcon);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // Tentukan label secara dinamis
    final isEdit = widget.habit != null;
    final title = isEdit ? 'Edit Habit' : 'Habit Baru';
    final buttonText = isEdit ? 'Simpan Perubahan' : 'Tambah Habit';

    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: const BoxDecoration(
        color: AppColors.sheetBg,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHandle(),
            const SizedBox(height: 24),
            Text(
              title, // Pakai title dinamis
              style: const TextStyle(
                  color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 20),
            _buildTextField(),
            const SizedBox(height: 24),
            _buildColorPicker(),
            const SizedBox(height: 24),
            _buildIconPicker(),
            const SizedBox(height: 28),
            _buildSubmitButton(buttonText), // Kirim label tombol
          ],
        ),
      ),
    );
  }

  // --- Widget Builders (tetap sama dengan modifikasi kecil pada label) ---

  Widget _buildHandle() {
    return Center(
      child: Container(
        width: 40, height: 4,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(100),
        ),
      ),
    );
  }

  Widget _buildTextField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: TextField(
        controller: _controller,
        autofocus: true,
        style: const TextStyle(color: Colors.white, fontSize: 16),
        decoration: InputDecoration(
          hintText: 'Nama habit (cth: Belajar Flutter)',
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 15),
          prefixIcon: Icon(Icons.edit_rounded, color: _selectedColor, size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        onSubmitted: (_) => _submit(),
      ),
    );
  }

  Widget _buildColorPicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Warna', style: TextStyle(color: AppColors.textMuted, fontSize: 13, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          children: AppColors.habitColors.map((color) {
            final isSelected = _selectedColor == color;
            return GestureDetector(
              onTap: () => setState(() => _selectedColor = color),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 36, height: 36,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: isSelected ? Border.all(color: Colors.white, width: 3) : null,
                  boxShadow: isSelected ? [BoxShadow(color: color.withOpacity(0.5), blurRadius: 10)] : [],
                ),
                child: isSelected ? const Icon(Icons.check_rounded, color: Colors.white, size: 18) : null,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildIconPicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Ikon', style: TextStyle(color: AppColors.textMuted, fontSize: 13, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10, runSpacing: 10,
          children: AppIcons.habitIcons.map((icon) {
            final isSelected = _selectedIcon == icon;
            return GestureDetector(
              onTap: () => setState(() => _selectedIcon = icon),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: isSelected ? _selectedColor.withOpacity(0.2) : Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isSelected ? _selectedColor : Colors.white.withOpacity(0.08), width: 1.5),
                ),
                child: Icon(icon, color: isSelected ? _selectedColor : AppColors.textMuted, size: 20),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(String label) {
    return GestureDetector(
      onTap: _isValid ? _submit : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: _isValid ? LinearGradient(colors: [_selectedColor, _selectedColor.withOpacity(0.7)]) : null,
          color: _isValid ? null : Colors.white.withOpacity(0.06),
          borderRadius: BorderRadius.circular(16),
          boxShadow: _isValid ? [BoxShadow(color: _selectedColor.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 6))] : [],
        ),
        child: Center(
          child: Text(
            label, // Pakai label dinamis
            style: TextStyle(
              color: _isValid ? Colors.white : Colors.white.withOpacity(0.3),
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}