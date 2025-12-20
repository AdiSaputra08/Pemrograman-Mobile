// lib/screens/form_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/wisata_model.dart';
import '../providers/wisata_provider.dart';

class FormScreen extends StatefulWidget {
  final Wisata? wisata;
  const FormScreen({super.key, this.wisata});

  @override
  _FormScreenState createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _namaController;
  late TextEditingController _deskController;
  late TextEditingController _lokasiController;
  late TextEditingController _imageController; 
  late TextEditingController _ratingController;
  String _selectedKategori = 'Pegunungan';
  final List<String> _kategoriList = ["Pegunungan", "Wisata", "Pantai", "Alam", "Kuliner", "Lainnya"];

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.wisata?.nama ?? '');
    _deskController = TextEditingController(text: widget.wisata?.deskripsi ?? '');
    _lokasiController = TextEditingController(text: widget.wisata?.lokasi ?? '');
    
    // FIX: Mengambil gambar pertama dari List<String> agar tidak error index
    String initialImageUrl = '';
    if (widget.wisata != null && widget.wisata!.imageUrls.isNotEmpty) {
      initialImageUrl = widget.wisata!.imageUrls[0];
    }
        
    _imageController = TextEditingController(text: initialImageUrl);
    _ratingController = TextEditingController(text: widget.wisata?.rating.toString() ?? '4.5');
    
    if (widget.wisata != null) {
      // Pastikan kategori yang tersimpan ada di list, kalau tidak, masukkan sementara
      if (!_kategoriList.contains(widget.wisata!.kategori)) {
        _kategoriList.add(widget.wisata!.kategori);
      }
      _selectedKategori = widget.wisata!.kategori;
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _deskController.dispose();
    _lokasiController.dispose();
    _imageController.dispose();
    _ratingController.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      // FIX: Mengubah URL tunggal dari controller menjadi List<String>
      final List<String> imageUrls = [_imageController.text.isEmpty 
          ? 'https://via.placeholder.com/300' 
          : _imageController.text
      ];

      final newWisata = Wisata(
        // ✅ PERBAIKAN PENTING 1: 
        // Jangan generate ID manual pakai DateTime (String).
        // Biarkan null agar SQLite otomatis generate Auto-Increment (Integer).
        id: widget.wisata?.id, 
        nama: _namaController.text,
        lokasi: _lokasiController.text,
        deskripsi: _deskController.text,
        kategori: _selectedKategori,
        imageUrls: imageUrls, 
        rating: double.tryParse(_ratingController.text) ?? 4.5,
        reviews: widget.wisata?.reviews ?? [],
      );

      final provider = Provider.of<WisataProvider>(context, listen: false);
      
      if (widget.wisata == null) {
        // Mode Tambah
        provider.addWisata(newWisata);
      } else {
        // ✅ PERBAIKAN PENTING 2: 
        // Provider updateWisata sekarang hanya butuh 1 argumen (objeknya saja).
        // ID sudah ada di dalam newWisata.id
        provider.updateWisata(newWisata); 
      }
      
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;
    final textColor = isDark ? Colors.white : Colors.black87;
    final cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final bgColor = isDark ? const Color(0xFF121212) : const Color(0xFFFAFAFA);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text(widget.wisata == null ? 'Tambah Wisata Baru' : 'Edit Wisata', style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        backgroundColor: bgColor,
        iconTheme: IconThemeData(color: textColor),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.save_rounded, color: primaryColor),
            onPressed: _saveForm,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Input Nama
              _buildTextField(
                controller: _namaController,
                label: 'Nama Destinasi',
                icon: Icons.landscape_rounded,
                isDark: isDark,
              ),
              const SizedBox(height: 16),

              // Input Lokasi
              _buildTextField(
                controller: _lokasiController,
                label: 'Lokasi',
                icon: Icons.location_on_rounded,
                isDark: isDark,
              ),
              const SizedBox(height: 16),
              
              // Input URL Gambar Utama
              _buildTextField(
                controller: _imageController,
                label: 'URL Gambar Utama',
                icon: Icons.image_rounded,
                isDark: isDark,
                keyboardType: TextInputType.url,
              ),
              const SizedBox(height: 16),

              // Input Deskripsi
              _buildTextField(
                controller: _deskController,
                label: 'Deskripsi',
                icon: Icons.description_rounded,
                isDark: isDark,
                maxLines: 4,
              ),
              const SizedBox(height: 16),
              
              // Input Rating
              _buildTextField(
                controller: _ratingController,
                label: 'Rating (0.0 - 5.0)',
                icon: Icons.star_half_rounded,
                isDark: isDark,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Rating harus diisi.';
                  }
                  final rating = double.tryParse(value);
                  if (rating == null || rating < 0 || rating > 5) {
                    return 'Rating harus antara 0.0 sampai 5.0.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Dropdown Kategori
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey.withOpacity(0.3)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Kategori',
                    icon: Icon(Icons.category_rounded, color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 16),
                  ),
                  value: _selectedKategori,
                  hint: const Text('Pilih Kategori'),
                  dropdownColor: cardColor,
                  style: TextStyle(color: textColor, fontSize: 16),
                  items: _kategoriList.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedKategori = newValue!;
                    });
                  },
                  validator: (value) => value == null ? 'Pilih kategori destinasi.' : null,
                ),
              ),

              const SizedBox(height: 32),

              ElevatedButton.icon(
                onPressed: _saveForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 5,
                ),
                icon: const Icon(Icons.check_rounded, color: Colors.white),
                label: Text(
                  widget.wisata == null ? 'TAMBAH' : 'SIMPAN PERUBAHAN',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool isDark,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    final textColor = isDark ? Colors.white : Colors.black87;
    final cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        style: TextStyle(color: textColor),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey),
          prefixIcon: Icon(icon, color: Colors.grey),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: cardColor,
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        ),
        validator: validator ?? (value) {
          if (value == null || value.isEmpty) {
            return '$label harus diisi.';
          }
          return null;
        },
      ),
    );
  }
}