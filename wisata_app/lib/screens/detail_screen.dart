// lib/screens/detail_screen.dart
import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/wisata_model.dart';
import '../providers/wisata_provider.dart';
import 'form_screen.dart';

class DetailScreen extends StatefulWidget {
  final Wisata wisata;

  const DetailScreen({super.key, required this.wisata});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Inisialisasi listener untuk indikator halaman
    _pageController.addListener(() {
      int next = _pageController.page!.round();
      if (_currentPage != next) {
        setState(() {
          _currentPage = next;
        });
      }
    });

    // ✅ ANIMASI GESER OTOMATIS (Auto-Scroll)
    if (widget.wisata.imageUrls.length > 1) {
      _timer = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
        if (!mounted) return;
        if (_pageController.hasClients) {
          int nextPageIndex = _currentPage + 1;
          if (nextPageIndex >= widget.wisata.imageUrls.length) {
            nextPageIndex = 0; // Kembali ke halaman pertama
          }
          _pageController.animateToPage(
            nextPageIndex,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  // ✅ FUNGSI HAPUS DATA (SAYA TAMBAHKAN INI)
  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Wisata?'),
        content: const Text('Data ini akan hilang permanen dari database.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              // Panggil Provider untuk hapus
              Provider.of<WisataProvider>(context, listen: false).removeWisata(widget.wisata.id!);
              Navigator.of(ctx).pop(); // Tutup Dialog
              Navigator.of(context).pop(); // Kembali ke Home
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Future<void> _openMap(BuildContext context) async {
    final query = "${widget.wisata.nama} ${widget.wisata.lokasi}";
    final googleMapsUrl = Uri.parse("https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(query)}");
    try {
      if (!await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication)) {
        throw 'Could not launch maps';
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Gagal buka peta: $e")));
      }
    }
  }

  // Helper untuk tombol aksi di header (Glassmorphism)
  Widget _buildGlassBtn({required IconData icon, required VoidCallback onTap, Color color = Colors.white}) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
        ),
      ),
    );
  }

  // Helper untuk Badge Rating/Review
  Widget _buildRatingReviewBadge({required Color surfaceColor, required Color textColor, required Color mutedColor, required Color primaryColor, required Wisata wisata}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: mutedColor.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            children: [
              const Icon(Icons.star_rounded, color: Colors.amber, size: 28),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${wisata.rating}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor)),
                  Text("Rating", style: TextStyle(fontSize: 12, color: mutedColor)),
                ],
              ),
            ],
          ),
          Container(width: 1, height: 30, color: mutedColor.withOpacity(0.2)),
          Row(
            children: [
              Icon(Icons.chat_bubble_rounded, color: primaryColor, size: 24),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${wisata.reviews.length}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor)),
                  Text("Reviews", style: TextStyle(fontSize: 12, color: mutedColor)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper untuk Review Card
  Widget _buildReviewCard(Review review, Color surfaceColor, Color textColor, Color mutedColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(radius: 18, backgroundImage: NetworkImage(review.userImage), backgroundColor: Colors.grey[300]),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.user, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: textColor)),
                    Text(review.date, style: TextStyle(color: mutedColor, fontSize: 11)),
                  ],
                ),
              ),
              Row(children: List.generate(5, (i) => Icon(Icons.star_rounded, size: 14, color: i < review.rating ? Colors.amber : Colors.grey[300])))
            ],
          ),
          const SizedBox(height: 12),
          Text(review.comment, style: TextStyle(color: mutedColor, fontSize: 14, height: 1.5)),
        ],
      ),
    );
  }

  // Helper untuk Bottom Navigation Bar (Petunjuk Arah)
  Widget _buildStickyBottomBar(BuildContext context, Color primaryColor, Color bgColor, Color mutedColor, VoidCallback onMapPressed) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          decoration: BoxDecoration(
            color: bgColor.withOpacity(0.8),
            border: Border(top: BorderSide(color: mutedColor.withOpacity(0.1))),
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 8,
            ),
            onPressed: onMapPressed,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map_rounded),
                SizedBox(width: 10),
                Text("Petunjuk Arah", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ✅ Tombol Melihat Foto Lain (Glassmorphism)
  Widget _buildGalleryButton(int totalImages) {
    return GestureDetector(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.photo_library_rounded, color: Colors.white, size: 16),
                const SizedBox(width: 8),
                Text(
                  "Lihat Semua Foto ($totalImages)",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WisataProvider>();
    final isFav = provider.isFavorite(widget.wisata.id);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;

    final bgColor = isDark ? const Color(0xFF121212) : const Color(0xFFFAFAFA);
    final surfaceColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF2D3436);
    final mutedColor = isDark ? Colors.grey[400]! : const Color(0xFF636E72); 
    
    final minHeight = MediaQuery.of(context).padding.top + kToolbarHeight;
    final List<String> imageUrls = widget.wisata.imageUrls;

    return Scaffold(
      backgroundColor: bgColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 380.0,
            pinned: true,
            stretch: true,
            backgroundColor: bgColor,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            
            leading: Padding(
              padding: const EdgeInsets.only(left: 16, top: 8),
              child: _buildGlassBtn(
                icon: Icons.arrow_back_ios_new_rounded,
                onTap: () => Navigator.pop(context),
              ),
            ),
            
            actions: [
              // 1. TOMBOL EDIT
              Padding(
                padding: const EdgeInsets.only(right: 8, top: 8),
                child: _buildGlassBtn(
                  icon: Icons.edit_rounded,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FormScreen(wisata: widget.wisata))),
                ),
              ),
              // 2. TOMBOL DELETE (SAYA SISIPKAN DI SINI)
              Padding(
                padding: const EdgeInsets.only(right: 8, top: 8),
                child: _buildGlassBtn(
                  icon: Icons.delete_rounded,
                  color: Colors.redAccent, // Warna merah biar jelas
                  onTap: () => _confirmDelete(context),
                ),
              ),
              // 3. TOMBOL FAVORITE
              Padding(
                padding: const EdgeInsets.only(right: 16, top: 8),
                child: _buildGlassBtn(
                  icon: isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: isFav ? Colors.redAccent : Colors.white,
                  onTap: () => provider.toggleFavorite(widget.wisata.id),
                ),
              ),
            ],
            
            flexibleSpace: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final double currentHeight = constraints.biggest.height;
                final double bigTitleOpacity = ((currentHeight - minHeight) / (380.0 - minHeight)).clamp(0.0, 1.0);
                final double smallTitleOpacity = 1.0 - bigTitleOpacity;

                return FlexibleSpaceBar(
                  centerTitle: false,
                  // Judul kecil (muncul saat kolaps)
                  title: Opacity(
                    opacity: smallTitleOpacity,
                    child: Text(
                      widget.wisata.nama,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  titlePadding: EdgeInsets.only(
                    left: 65, 
                    bottom: currentHeight > minHeight + 10 ? 70 : minHeight - kToolbarHeight + 8,
                  ),
                  
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      // CAROUSEL GAMBAR (Multiple Images dengan PageView)
                      PageView.builder(
                        controller: _pageController,
                        itemCount: imageUrls.length,
                        itemBuilder: (context, index) {
                          final imageWidget = Image.network(
                            imageUrls[index],
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(color: Colors.grey),
                          );

                          if (index == 0) {
                            return Hero(tag: 'img-${widget.wisata.id}', child: imageWidget);
                          }
                          return imageWidget;
                        },
                      ),

                      // Gradasi Bawah Gambar agar Konten menyatu
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              bgColor.withOpacity(0.5),
                              bgColor,
                            ],
                            stops: const [0.6, 0.9, 1.0],
                          ),
                        ),
                      ),
                      
                      // 1. Indikator Halaman (Dots)
                      if (imageUrls.length > 1)
                        Positioned(
                          bottom: 100, 
                          left: 0, 
                          right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(imageUrls.length, (index) => 
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                height: 8,
                                width: _currentPage == index ? 24 : 8,
                                decoration: BoxDecoration(
                                  color: _currentPage == index ? Colors.white : Colors.white54,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                          ),
                        ),
                      
                      // 2. Tombol Lihat Semua Foto (Glassmorphism)
                      if (imageUrls.length > 1)
                        Positioned(
                          bottom: 82, 
                          right: 24,
                          child: Opacity(
                            opacity: bigTitleOpacity,
                            child: _buildGalleryButton(imageUrls.length),
                          ),
                        ),

                      // LOKASI dan JUDUL BESAR
                      Positioned(
                        bottom: 40 + (380.0 - currentHeight) * 0.5,
                        left: 24,
                        right: 24,
                        child: Opacity(
                          opacity: bigTitleOpacity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Judul Besar
                              Text(
                                widget.wisata.nama,
                                style: const TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  shadows: [Shadow(color: Colors.black87, blurRadius: 10)],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.location_on, color: Colors.white, size: 18),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      widget.wisata.lokasi,
                                      style: const TextStyle(fontSize: 16, color: Colors.white70, fontWeight: FontWeight.w500),
                                      maxLines: 1, overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          
          // 2. KONTEN BODY (SliverToBoxAdapter)
          SliverToBoxAdapter(
            child: Container(
              color: bgColor,
              padding: const EdgeInsets.only(top: 0, left: 24, right: 24, bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  const SizedBox(height: 24),
                  
                  // Rating & Review Info (Badge)
                  _buildRatingReviewBadge(
                    surfaceColor: surfaceColor,
                    textColor: textColor,
                    mutedColor: mutedColor,
                    primaryColor: primaryColor,
                    wisata: widget.wisata,
                  ),

                  const SizedBox(height: 24),
                  Divider(color: mutedColor.withOpacity(0.1), thickness: 1),
                  const SizedBox(height: 24),
                  
                  // DESKRIPSI
                  Text("Tentang", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
                  const SizedBox(height: 12),
                  Text(
                    widget.wisata.deskripsi,
                    style: TextStyle(fontSize: 16, height: 1.7, color: mutedColor),
                    textAlign: TextAlign.justify,
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // ULASAN SECTION
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Ulasan (${widget.wisata.reviews.length})", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
                      Icon(Icons.arrow_forward_ios_rounded, size: 16, color: mutedColor)
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // LIST ULASAN
                  if (widget.wisata.reviews.isEmpty)
                    Center(child: Text("Belum ada ulasan.", style: TextStyle(color: mutedColor)))
                  else
                    ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: widget.wisata.reviews.length,
                      itemBuilder: (ctx, index) {
                        final review = widget.wisata.reviews[index];
                        return _buildReviewCard(review, surfaceColor, textColor, mutedColor);
                      },
                    ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      
      // Tombol Petunjuk Arah (Sticky Bottom)
      bottomNavigationBar: _buildStickyBottomBar(
        context, 
        primaryColor, 
        bgColor, 
        mutedColor, 
        () => _openMap(context),
      ),
    );
  }
}