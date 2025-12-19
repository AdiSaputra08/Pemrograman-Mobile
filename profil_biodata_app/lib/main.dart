import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// Fungsi untuk membuka URL. Ditambahkan 'webOnlyWindowName' agar membuka di tab baru pada browser.
Future<void> _launchUrl(Uri url) async {
  if (await canLaunchUrl(url)) {
    await launchUrl(url, webOnlyWindowName: '_blank');
  } else {
    throw 'Tidak bisa membuka $url';
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Biodata',
      theme: ThemeData(
        primarySwatch: Colors.lightBlue,
        scaffoldBackgroundColor: const Color(0xFF3E3E40),
        fontFamily: 'Montserrat',
      ),
      home: const BiodataPage(),
    );
  }
}

// WIDGET SLIDER: Untuk menampilkan Data Diri (Pendidikan, Keterampilan, dll.)
class DataDiriSlider extends StatefulWidget {
  const DataDiriSlider({super.key});

  @override
  State<DataDiriSlider> createState() => _DataDiriSliderState();
}

class _DataDiriSliderState extends State<DataDiriSlider> {
  late final PageController _pageController;
  int _currentPage = 0;

  final List<Map<String, dynamic>> _data = [
    {
      'icon': Icons.person,
      'title': 'Data Pribadi',
      'subtitle': 'Lahir: 8 Maret 2005\n Jenis Kelamin: Laki-laki\n Status: Mahasiswa',
    },
    {
      'icon': Icons.school,
      'title': 'Pendidikan',
      'subtitle': 'SD Negeri 93/VII\n SMPIT Nurul Falah\n SMK Nurul Falah\n Universitas Islam Negeri Sulthan Thaha Saifuddin Jambi',
    },
    {
      'icon': Icons.code,
      'title': 'Keterampilan',
      'subtitle': 'Sedang mempelajari Flutter, Dart, Firebase, UI/UX Design (Figma)',
    },
    {
      'icon': Icons.interests,
      'title': 'Hobi',
      'subtitle': 'Olahraga dan Ngoding',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);
    _pageController.addListener(() {
      setState(() {
        if (_pageController.page != null) {
          _currentPage = _pageController.page!.round();
        }
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Data Diri',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF00B2FF),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 160, // Menambah tinggi area slider
          child: PageView.builder(
            controller: _pageController,
            itemCount: _data.length,
            itemBuilder: (context, index) {
              final scale = _currentPage == index ? 1.0 : 0.95;
              return TweenAnimationBuilder(
                duration: const Duration(milliseconds: 350),
                tween: Tween(begin: scale, end: scale),
                curve: Curves.ease,
                child: _buildSliderCard(
                  _data[index]['title'],
                  _data[index]['subtitle'],
                  _data[index]['icon'],
                ),
                builder: (context, value, child) {
                  return Transform.scale(scale: value, child: child);
                },
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_data.length, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              height: 8.0,
              width: _currentPage == index ? 24.0 : 8.0,
              decoration: BoxDecoration(
                color: _currentPage == index ? Colors.blueGrey[800] : Colors.grey,
                borderRadius: BorderRadius.circular(12),
              ),
            );
          }),
        ),
      ],
    );
  }

  // Perbaikan pada Kartu Slider agar bisa di-scroll jika konten panjang
  Widget _buildSliderCard(String title, String subtitle, IconData icon) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.lightBlue, size: 32),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// Halaman Utama Aplikasi
class BiodataPage extends StatelessWidget {
  const BiodataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Biodata',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.lightBlue[800],
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage('assets/background.jpeg'),
                  fit: BoxFit.cover,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage('assets/profil.jpg'),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Adi Saputra',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Pengembang Flutter | Desainer UI/UX',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildSocialButton(
                        'https://wa.me/6282298698393',
                        FontAwesomeIcons.whatsapp,
                        Colors.green,
                      ),
                      const SizedBox(width: 20),
                      _buildSocialButton(
                        'https://www.instagram.com/adisaputraa31/',
                        FontAwesomeIcons.instagram,
                        Colors.pink,
                      ),
                      const SizedBox(width: 20),
                      _buildSocialButton(
                        'https://mail.google.com/mail/u/0/?tab=rm&ogbl#inboxq',
                        Icons.email,
                        Colors.red,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Konten Utama
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tentang Saya',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF00B2FF),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildBioCard('Email', 'adisaputra.mahasiswa.unama@gmail.com', Icons.email),
                  _buildBioCard('Telepon', '+62 822 9869 8393', Icons.phone),
                  _buildBioCard(
                    'Lokasi',
                    'Rimbo Bujang, Kabupaten Tebo, Provinsi Jambi',
                    Icons.location_on,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Portofolio',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF00AEFA),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildPortfolioButton(
                    context,
                    'Lihat Portofolio',
                    Icons.work,
                    Colors.lightBlue,
                  ),
                  const SizedBox(height: 24),
                  const DataDiriSlider(),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget Helper ---

  Widget _buildSocialButton(String url, IconData icon, Color color) {
    return InkWell(
      onTap: () {
        _launchUrl(Uri.parse(url));
      },
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }

  // Perbaikan pada Kartu Tentang Saya agar teks tidak terpotong
  Widget _buildBioCard(String title, String subtitle, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.lightBlue, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPortfolioButton(
      BuildContext context,
      String text,
      IconData icon,
      Color color,
      ) {
    return ElevatedButton.icon(
      onPressed: () {
        _launchUrl(Uri.parse('https://github.com/AdiSaputra08'));
      },
      icon: Icon(icon, color: Colors.white),
      label: Text(text, style: const TextStyle(color: Colors.white)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 3,
      ),
    );
  }
}


