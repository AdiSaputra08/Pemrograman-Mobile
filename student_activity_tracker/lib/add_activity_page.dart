// lib/add_activity_page.dart

import 'package:flutter/material.dart';
import 'package:student_activity_tracker/model/activity_model.dart';

class AddActivityPage extends StatefulWidget {
  const AddActivityPage({super.key});

  @override
  State<AddActivityPage> createState() => _AddActivityPageState();
}

class _AddActivityPageState extends State<AddActivityPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();

  String? _selectedCategory;
  double _duration = 1.0;
  bool _isCompleted = false;

  final List<String> _categories = [
    'Belajar',
    'Ibadah',
    'Olahraga',
    'Hiburan',
    'Lainnya'
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _saveActivity() {
    if (_formKey.currentState!.validate()) {
      final newActivity = Activity(
        name: _nameController.text.trim(),
        category: _selectedCategory!,
        durationInHours: _duration,
        isCompleted: _isCompleted,
        notes: _notesController.text.trim(),
      );
      Navigator.pop(context, newActivity);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Aktivitas Baru'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Aktivitas',
                  hintText: 'Mis: Belajar Flutter',
                  prefixIcon: Icon(Icons.edit_note),
                ),
                textCapitalization: TextCapitalization.sentences,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama Aktivitas tidak boleh kosong.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                // --- PERBAIKAN 1: 'value' -> 'initialValue' ---
                initialValue: _selectedCategory,

                // --- PERBAIKAN 2: 'withOpacity' -> 'withAlpha' (0.6 * 255 = 153) ---
                hint: Text('Pilih Kategori', style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant.withAlpha(153))),

                dropdownColor: theme.colorScheme.surfaceContainerHighest,
                style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.category_outlined),
                ),
                items: _categories.map((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _selectedCategory = newValue;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Kategori Aktivitas wajib dipilih.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              Card(
                elevation: 0,
                color: theme.colorScheme.surfaceContainerHighest,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Durasi: ${_duration.toStringAsFixed(1)} jam',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, color: theme.colorScheme.onSurface),
                      ),
                      Slider(
                        value: _duration,
                        min: 1.0,
                        max: 8.0,
                        divisions: 7,
                        label: _duration.toStringAsFixed(1),
                        activeColor: theme.colorScheme.primary,
                        inactiveColor: theme.colorScheme.onSurfaceVariant,
                        onChanged: (newValue) {
                          setState(() {
                            _duration = newValue;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Card(
                elevation: 0,
                color: theme.colorScheme.surfaceContainerHighest,
                child: SwitchListTile(
                  title: Text('Sudah Selesai', style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurface)),
                  value: _isCompleted,
                  onChanged: (newValue) {
                    setState(() {
                      _isCompleted = newValue;
                    });
                  },
                  secondary: Icon(_isCompleted
                      ? Icons.check_circle_outline
                      : Icons.radio_button_unchecked, color: theme.colorScheme.onSurfaceVariant),

                  // --- PERBAIKAN 3: 'activeColor' -> 'activeThumbColor' & 'activeTrackColor' ---
                  activeThumbColor: theme.colorScheme.primary,
                  activeTrackColor: theme.colorScheme.primary.withAlpha(100), // (misal: 100 alpha)

                  // --- PERBAIKAN 4: 'withOpacity' -> 'withAlpha' ---
                  // 0.6 * 255 = 153
                  inactiveThumbColor: theme.colorScheme.onSurfaceVariant.withAlpha(153),
                  // 0.2 * 255 = 51
                  inactiveTrackColor: theme.colorScheme.onSurfaceVariant.withAlpha(51),
                ),
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Catatan Tambahan (Opsional)',
                  hintText: 'Tulis detail aktivitas Anda...',
                  prefixIcon: Icon(Icons.notes),
                ),
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: _saveActivity,
                icon: const Icon(Icons.save_alt_outlined),
                label: const Text('Simpan Aktivitas'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}