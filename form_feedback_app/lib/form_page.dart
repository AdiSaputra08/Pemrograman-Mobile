// lib/form_page.dart
import 'package:flutter/material.dart';
import 'result_page.dart';
import 'feedback_data.dart';

class FeedbackFormPage extends StatefulWidget {
  final Function(FeedbackData) onFeedbackSubmitted;
  // Data opsional untuk mode Edit
  final FeedbackData? feedbackToEdit;

  const FeedbackFormPage({
    super.key,
    required this.onFeedbackSubmitted,
    this.feedbackToEdit, // Dibuat opsional
  });

  @override
  State<FeedbackFormPage> createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _commentController = TextEditingController();
  int _rating = 1;

  // Variabel untuk melacak mode
  bool get _isEditMode => widget.feedbackToEdit != null;
  // Variabel untuk menyimpan timestamp asli (penting untuk update)
  DateTime _originalTimestamp = DateTime.now();

  @override
  void initState() {
    super.initState();
    // Logika untuk mode Edit
    if (_isEditMode) {
      // Jika ini mode edit, isi form dengan data yang ada
      _nameController.text = widget.feedbackToEdit!.name;
      _commentController.text = widget.feedbackToEdit!.comment;
      _rating = widget.feedbackToEdit!.rating;
      _originalTimestamp = widget.feedbackToEdit!.timestamp;
    }
  }

  Widget _buildRatingStars() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        int starValue = index + 1;
        return IconButton(
          icon: Icon(
            starValue <= _rating ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: 40,
          ),
          onPressed: () {
            setState(() {
              _rating = starValue;
            });
          },
        );
      }),
    );
  }

  void _submitFeedback() {
    if (_formKey.currentState!.validate()) {
      // Buat objek data baru
      final newFeedback = FeedbackData(
        name: _nameController.text,
        comment: _commentController.text,
        rating: _rating,
        // Jika mode edit, gunakan timestamp asli. Jika baru, buat baru.
        timestamp: _isEditMode ? _originalTimestamp : DateTime.now(),
      );

      // Panggil callback (bisa _addFeedback or _updateFeedback)
      widget.onFeedbackSubmitted(newFeedback);

      // Logika Navigasi Berbeda
      if (_isEditMode) {
        // Jika mode edit, kembali ke halaman riwayat
        Navigator.pop(context);
      } else {
        // Jika mode tambah, pergi ke halaman confetti
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FeedbackResultPage(
              feedback: newFeedback,
            ),
          ),
        );

        // Bersihkan form hanya jika mode tambah
        _formKey.currentState!.reset();
        _nameController.clear();
        _commentController.clear();
        setState(() {
          _rating = 1;
        });
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Judul Appbar dinamis
        title: Text(_isEditMode ? 'Edit Feedback' : 'Formulir Feedback'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _isEditMode ? 'Perbarui Masukan Anda' : 'Beri Masukan Anda',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Nama Anda',
                        prefixIcon: Icon(Icons.person),
                      ),
                      // --- INI PERBAIKAN VALIDATOR 1 ---
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nama tidak boleh kosong';
                        }
                        return null; // <-- WAJIB ADA
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _commentController,
                      decoration: const InputDecoration(
                        labelText: 'Komentar Anda',
                        prefixIcon: Icon(Icons.comment),
                        alignLabelWithHint: true,
                      ),
                      maxLines: 4,
                      // --- INI PERBAIKAN VALIDATOR 2 ---
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Komentar tidak boleh kosong';
                        }
                        return null; // <-- WAJIB ADA
                      },
                    ),
                    const SizedBox(height: 32),
                    // --- INI PERBAIKAN TEXT (Baris 161) ---
                    Text(
                      'Beri Rating (1-5):',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildRatingStars(),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      onPressed: _submitFeedback,
                      // Teks Tombol Dinamis
                      child: Text(_isEditMode ? 'Simpan Perubahan' : 'Kirim Feedback'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}