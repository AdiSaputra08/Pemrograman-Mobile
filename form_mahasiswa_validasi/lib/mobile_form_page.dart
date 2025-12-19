import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Diperlukan untuk HapticFeedback

class MobileFormPage extends StatefulWidget {
  const MobileFormPage({super.key});

  @override
  State<MobileFormPage> createState() => _MobileFormPageState();
}

class _MobileFormPageState extends State<MobileFormPage> {
  // Controller Halaman
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  // Controller Text
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _hpController = TextEditingController();

  // Data Form
  String? _jurusan;
  double _semester = 1.0;
  bool _setuju = false;

  // Data Hobi
  final List<String> _selectedHobbies = [];
  final List<String> _hobyOptions = ['Coding', 'Olahraga', 'Musik', 'Travel', 'Game', 'Membaca'];

  // List Jurusan
  final List<String> _jurusanOptions = ['Teknik Informatika', 'Sistem Informasi', 'Ilmu Komputer', 'DKV', 'Bisnis Digital'];

  // Kunci Validasi Halaman 1
  final _formKeyStep1 = GlobalKey<FormState>();

  @override
  void dispose() {
    _pageController.dispose();
    _namaController.dispose();
    _emailController.dispose();
    _hpController.dispose();
    super.dispose();
  }

  // --- LOGIC NAVIGASI ---
  void _nextPage() async {
    HapticFeedback.lightImpact();

    if (_currentIndex == 0) {
      if (!_formKeyStep1.currentState!.validate()) return;
    } else if (_currentIndex == 1) {
      if (_jurusan == null) {
        _showToast("⚠️ Pilih jurusan dulu ya!");
        return;
      }
      if (_selectedHobbies.isEmpty) {
        _showToast("⚠️ Pilih minimal 1 hobi");
        return;
      }
    }

    if (_currentIndex < 2) {
      setState(() => _currentIndex++);
      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutQuint,
      );
    } else {
      _submitForm();
    }
  }

  void _prevPage() {
    HapticFeedback.lightImpact();
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutQuint,
      );
    }
  }

  void _submitForm() {
    if (!_setuju) {
      _showToast("⚠️ Anda harus menyetujui S&K", isError: true);
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: const EdgeInsets.all(30),
        decoration: const BoxDecoration(
          color: Color(0xFF1E1E1E),
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 50, height: 5, decoration: BoxDecoration(color: Colors.grey[800], borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 30),
            const Icon(Icons.check_circle_rounded, color: Color(0xFF03DAC6), size: 80),
            const SizedBox(height: 20),
            const Text("Berhasil!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 10),
            Text("Data mahasiswa ${_namaController.text} berhasil disimpan.", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey[400])),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFBB86FC),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Tutup", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showToast(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message, style: const TextStyle(fontWeight: FontWeight.bold)),
      backgroundColor: isError ? Colors.redAccent : const Color(0xFF333333),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(20),
    ));
  }

  // --- UI WIDGETS ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: Column(
            children: [
              // 1. Header & Progress
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Row(
                  children: [
                    if (_currentIndex > 0)
                      GestureDetector(
                        onTap: _prevPage,
                        child: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.grey),
                      ),
                    Expanded(
                      child: Column(
                        children: [
                          Text("Langkah ${_currentIndex + 1} dari 3", style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                          const SizedBox(height: 8),
                          // Custom Animated Linear Progress
                          Stack(
                            children: [
                              Container(height: 6, decoration: BoxDecoration(color: Colors.grey[800], borderRadius: BorderRadius.circular(10))),
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                height: 6,
                                width: MediaQuery.of(context).size.width * ((_currentIndex + 1) / 3),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(colors: [Color(0xFFBB86FC), Color(0xFF03DAC6)]),
                                  borderRadius: BorderRadius.circular(10)
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // 2. Main Content (PageView)
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _buildStep1(),
                    _buildStep2(),
                    _buildStep3(),
                  ],
                ),
              ),

              // 3. Bottom Button
              Container(
                padding: const EdgeInsets.all(24),
                child: ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _currentIndex == 2 ? const Color(0xFF03DAC6) : const Color(0xFFBB86FC),
                    foregroundColor: Colors.black,
                    elevation: 5,
                    shadowColor: (_currentIndex == 2 ? const Color(0xFF03DAC6) : const Color(0xFFBB86FC)).withOpacity(0.4),
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text(
                    _currentIndex == 2 ? "Simpan Data" : "Lanjut",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Step 1: Identitas ---
  Widget _buildStep1() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Form(
        key: _formKeyStep1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Halo!\nSiapa namamu?", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 10),
            Text("Isi data diri kamu dengan benar ya.", style: TextStyle(color: Colors.grey[500], fontSize: 16)),
            const SizedBox(height: 40),
            _buildInput(_namaController, "Nama Lengkap", Icons.person_outline),
            const SizedBox(height: 20),
            _buildInput(_emailController, "Email", Icons.email_outlined, isEmail: true),
            const SizedBox(height: 20),
            _buildInput(_hpController, "Nomor HP / WA", Icons.phone_android_outlined, isPhone: true),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  // --- Step 2: Akademik ---
  Widget _buildStep2() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Minat & \nAkademik", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 30),
          const Text("Jurusan", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2C),
              borderRadius: BorderRadius.circular(16),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: _jurusan,
                hint: const Text("Pilih Jurusan", style: TextStyle(color: Colors.grey)),
                dropdownColor: const Color(0xFF2C2C2C),
                icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFFBB86FC)),
                items: _jurusanOptions.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(color: Colors.white)))).toList(),
                onChanged: (v) => setState(() => _jurusan = v),
              ),
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Semester", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
              Text("Ke-${_semester.round()}", style: const TextStyle(color: Color(0xFFBB86FC), fontWeight: FontWeight.bold)),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: const Color(0xFFBB86FC),
              thumbColor: Colors.white,
              overlayColor: const Color(0xFFBB86FC).withOpacity(0.2),
            ),
            child: Slider(
              value: _semester, min: 1, max: 8, divisions: 7,
              onChanged: (v) => setState(() => _semester = v),
            ),
          ),
          const SizedBox(height: 20),
          const Text("Hobi (Boleh lebih dari satu)", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Wrap(
            spacing: 10, runSpacing: 10,
            children: _hobyOptions.map((hobby) {
              final isSelected = _selectedHobbies.contains(hobby);
              return FilterChip(
                label: Text(hobby),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    selected ? _selectedHobbies.add(hobby) : _selectedHobbies.remove(hobby);
                  });
                  HapticFeedback.selectionClick();
                },
                backgroundColor: const Color(0xFF2C2C2C),
                selectedColor: const Color(0xFFBB86FC).withOpacity(0.2),
                checkmarkColor: const Color(0xFFBB86FC),
                labelStyle: TextStyle(color: isSelected ? const Color(0xFFBB86FC) : Colors.white),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: isSelected ? const Color(0xFFBB86FC) : Colors.transparent)
                ),
                showCheckmark: false,
              );
            }).toList(),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }

  // --- Step 3: Konfirmasi ---
  Widget _buildStep3() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2C),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              children: [
                const Text("Cek Data Kamu", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const Divider(color: Colors.white10, height: 30),
                _summaryRow("Nama", _namaController.text),
                _summaryRow("Email", _emailController.text),
                _summaryRow("Jurusan", _jurusan ?? "-"),
                _summaryRow("Semester", _semester.round().toString()),
                _summaryRow("Hobi", _selectedHobbies.join(", ")),
              ],
            ),
          ),
          const SizedBox(height: 30),
          InkWell(
            onTap: () {
              setState(() => _setuju = !_setuju);
              HapticFeedback.selectionClick();
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: _setuju ? const Color(0xFF03DAC6).withOpacity(0.1) : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _setuju ? const Color(0xFF03DAC6) : Colors.grey),
              ),
              child: Row(
                children: [
                  Icon(
                    _setuju ? Icons.check_box : Icons.check_box_outline_blank,
                    color: _setuju ? const Color(0xFF03DAC6) : Colors.grey,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text("Saya menyatakan data di atas adalah benar dan menyetujui syarat ketentuan.",
                      style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String label, IconData icon, {bool isEmail = false, bool isPhone = false}) {
    return TextFormField(
      controller: controller,
      keyboardType: isEmail ? TextInputType.emailAddress : (isPhone ? TextInputType.phone : TextInputType.text),
      style: const TextStyle(color: Colors.white),
      validator: (val) {
        if (val == null || val.isEmpty) return 'Wajib diisi';
        if (isEmail && !val.contains('@')) return 'Email tidak valid';
        if (isPhone && val.length < 10) return 'Nomor tidak valid';
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey),
        prefixIcon: Icon(icon),
      ),
    );
  }

  Widget _summaryRow(String label, String val) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 80, child: Text(label, style: TextStyle(color: Colors.grey[500], fontSize: 13))),
          Expanded(child: Text(val, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold), textAlign: TextAlign.right)),
        ],
      ),
    );
  }
}