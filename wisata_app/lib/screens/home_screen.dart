import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wisata_provider.dart';
import '../models/wisata_model.dart';
import 'detail_screen.dart';
import 'form_screen.dart';

// ==========================================
// 1. DELEGATE HEADER (Sticky Kategori + Icon Search)
// ==========================================
class _ModernStickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  final List<String> categories;
  final int selectedIndex;
  final ValueChanged<int> onCategorySelected;
  final VoidCallback onSearchTap;
  final bool showStickySearch; 
  final BuildContext context;

  _ModernStickyHeaderDelegate({
    required this.categories,
    required this.selectedIndex,
    required this.onCategorySelected,
    required this.onSearchTap,
    required this.showStickySearch,
    required this.context,
  });

  @override
  double get maxExtent => 70.0;
  @override
  double get minExtent => 70.0;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldColor = Theme.of(context).scaffoldBackgroundColor;
    
    // Warna Adaptif
    final Color activeColor = isDark ? Colors.tealAccent[200]! : const Color(0xFF00695C);
    final Color pillColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color textColorSelected = isDark ? Colors.black : Colors.white;
    final Color textColorUnselected = isDark ? Colors.white70 : Colors.grey[700]!;

    return Container(
      decoration: BoxDecoration(
        color: scaffoldColor,
        boxShadow: showStickySearch 
          ? [BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 10, offset: const Offset(0, 5))] 
          : [],
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          // A. LIST KATEGORI
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            top: 10, bottom: 10, left: 0,
            right: showStickySearch ? 70 : 0, 
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              physics: const BouncingScrollPhysics(),
              itemCount: categories.length,
              itemBuilder: (ctx, index) {
                final isSelected = selectedIndex == index;
                // ✅ LOGIKA KHUSUS: Jika kategori "Favorit", kasih ikon hati
                final isFavoriteTab = categories[index] == "Favorit";
                
                return GestureDetector(
                  onTap: () => onCategorySelected(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? activeColor : pillColor,
                      borderRadius: BorderRadius.circular(50),
                      boxShadow: isSelected
                          ? [BoxShadow(color: activeColor.withAlpha(100), blurRadius: 8, offset: const Offset(0, 4))]
                          : [BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 4, offset: const Offset(0, 2))],
                      border: Border.all(
                        color: isSelected ? Colors.transparent : Colors.grey.withAlpha(30),
                      ),
                    ),
                    child: Center(
                      child: Row(
                        children: [
                          if (isFavoriteTab) ...[
                            Icon(
                              Icons.favorite_rounded, 
                              size: 16, 
                              color: isSelected ? textColorSelected : Colors.redAccent
                            ),
                            const SizedBox(width: 8),
                          ],
                          Text(
                            categories[index],
                            style: TextStyle(
                              color: isSelected ? textColorSelected : textColorUnselected,
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // B. TOMBOL SEARCH STICKY
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            top: 12,
            right: showStickySearch ? 24 : -60, 
            width: 45, height: 45,
            child: Container(
              decoration: BoxDecoration(
                color: pillColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.black.withAlpha(30), blurRadius: 5, offset: const Offset(0, 2))
                ],
              ),
              child: IconButton(
                icon: Icon(Icons.search, color: activeColor),
                onPressed: onSearchTap, 
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _ModernStickyHeaderDelegate oldDelegate) {
    return selectedIndex != oldDelegate.selectedIndex ||
           showStickySearch != oldDelegate.showStickySearch;
  }
}

// ==========================================
// 2. MAIN SCREEN
// ==========================================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  int _selectedIndex = 0;
  
  // ✅ UPDATE: Menambahkan "Favorit" ke dalam daftar kategori
  final List<String> _categories = ["Semua", "Favorit", "Pegunungan", "Wisata", "Pantai"];
  
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  bool _showStickySearch = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<WisataProvider>().loadPreferences();
      context.read<WisataProvider>().fetchWisata();
    });
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > 150 && !_showStickySearch) {
      setState(() => _showStickySearch = true);
    } else if (_scrollController.offset <= 150 && _showStickySearch) {
      setState(() => _showStickySearch = false);
    }
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.toLowerCase();
    });
  }

  void _onCategorySelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _scrollToTopAndFocus() {
    _scrollController.animateTo(
      0, 
      duration: const Duration(milliseconds: 600), 
      curve: Curves.easeOutQuart 
    );
  }

  // ✅ LOGIKA FILTER BARU (Termasuk Filter Favorit)
  List<Wisata> _getFilteredData(WisataProvider provider) {
    List<Wisata> filteredList;
    String selectedCategory = _categories[_selectedIndex];

    // 1. Filter Dasar Berdasarkan Kategori
    if (selectedCategory == 'Semua') {
      filteredList = provider.wisataList;
    } else if (selectedCategory == 'Favorit') {
      // Ambil hanya yang di-love
      filteredList = provider.wisataList.where((item) => provider.isFavorite(item.id)).toList();
    } else {
      // Ambil berdasarkan string kategori (Pegunungan, dll)
      filteredList = provider.getByCategory(selectedCategory);
    }

    // 2. Filter Lanjutan Berdasarkan Search Query
    if (_searchQuery.isEmpty) return filteredList;
    
    return filteredList.where((wisata) {
      return wisata.nama.toLowerCase().contains(_searchQuery) || 
             wisata.lokasi.toLowerCase().contains(_searchQuery);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WisataProvider>();
    final List<Wisata> finalFilteredData = _getFilteredData(provider);

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scaffoldBg = isDark ? const Color(0xFF121212) : const Color(0xFFF5F7FA); 
    final accentColor = isDark ? Colors.tealAccent[200]! : const Color(0xFF00695C);
    final searchBarBg = isDark ? Colors.grey[800] : Colors.white;
    final searchHintColor = isDark ? Colors.grey[400] : Colors.grey[500];
    final searchTextColor = isDark ? Colors.white : Colors.black87;

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        slivers: [
          // APP BAR
          SliverAppBar(
            expandedHeight: 280.0,
            floating: false,
            pinned: true,
            backgroundColor: scaffoldBg,
            elevation: 0,
            title: Row(
              children: [
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: _showStickySearch ? 0.0 : 1.0, 
                  child: Text(
                    "WisataNesia",
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: _showStickySearch ? 0.0 : 1.0, 
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: searchBarBg,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          if (!isDark) BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 4)
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        textAlignVertical: TextAlignVertical.center,
                        style: TextStyle(fontSize: 14, color: searchTextColor),
                        cursorColor: accentColor,
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: "Cari destinasi...",
                          hintStyle: TextStyle(fontSize: 13, color: searchHintColor),
                          prefixIcon: Icon(Icons.search, color: accentColor, size: 20),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? GestureDetector(
                                  onTap: () {
                                    _searchController.clear();
                                    setState(() => _searchQuery = '');
                                  },
                                  child: Icon(Icons.close, color: searchHintColor, size: 18),
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            actions: [
               Container(
                 margin: const EdgeInsets.only(right: 16),
                 decoration: BoxDecoration(
                   color: isDark ? Colors.white.withAlpha(25) : Colors.white,
                   shape: BoxShape.circle,
                   boxShadow: isDark ? [] : [
                     BoxShadow(color: Colors.black.withAlpha(15), blurRadius: 10, offset: const Offset(0, 4))
                   ]
                 ),
                 child: IconButton(
                    icon: Icon(provider.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
                    color: isDark ? Colors.amber : Colors.grey[800],
                    onPressed: () => provider.toggleTheme(),
                  ),
               ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.parallax,
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    "https://image.pollinations.ai/prompt/Indonesia%20nature%20landscape%20mountain%20beach%204k?width=1080&height=1080&nologo=true",
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, _, __) => Container(color: Colors.grey[800]),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter, end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black54, Colors.black87],
                        stops: [0.3, 0.7, 1.0],
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 24, bottom: 40,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Jelajahi",
                          style: TextStyle(color: Colors.white70, fontSize: 18, fontWeight: FontWeight.w500),
                        ),
                        Text(
                          "Keindahan Indonesia.",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 28, height: 1.2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(30),
              child: Container(
                height: 30,
                decoration: BoxDecoration(
                  color: scaffoldBg,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(35)),
                ),
              ),
            ),
          ),

          // STICKY HEADER (Kategori)
          SliverPersistentHeader(
            pinned: true,
            delegate: _ModernStickyHeaderDelegate(
              categories: _categories,
              selectedIndex: _selectedIndex,
              onCategorySelected: _onCategorySelected,
              onSearchTap: _scrollToTopAndFocus,
              showStickySearch: _showStickySearch,
              context: context,
            ),
          ),

          // LIST DATA
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 10, 24, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (finalFilteredData.isEmpty)
                    SizedBox(
                      height: 250,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                             // Ikon berubah tergantung konteks
                             Icon(
                               _categories[_selectedIndex] == 'Favorit' 
                                  ? Icons.favorite_border_rounded 
                                  : Icons.travel_explore_rounded, 
                               size: 80, 
                               color: Colors.grey[isDark ? 700 : 300]
                             ),
                             const SizedBox(height: 16),
                             Text(
                               _categories[_selectedIndex] == 'Favorit'
                                  ? "Belum ada wisata favorit."
                                  : (_searchQuery.isEmpty ? "Belum ada destinasi." : "Destinasi tidak ditemukan."), 
                               style: TextStyle(color: Colors.grey[500], fontSize: 16),
                             ),
                          ],
                        ),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: finalFilteredData.length,
                      itemBuilder: (ctx, index) => _buildModernCard(finalFilteredData[index], context, accentColor),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FormScreen())),
        backgroundColor: accentColor,
        label: Text("Destinasi Baru", style: TextStyle(color: isDark ? Colors.black : Colors.white, fontWeight: FontWeight.bold)),
        icon: Icon(Icons.add_location_alt_rounded, color: isDark ? Colors.black : Colors.white),
      ),
    );
  }

  Widget _buildModernCard(Wisata item, BuildContext context, Color accentColor) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final provider = context.watch<WisataProvider>();
    final isFav = provider.isFavorite(item.id);

    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(wisata: item))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 24),
        height: 280,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: cardBg,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(isDark ? 50 : 15),
              blurRadius: 20,
              offset: const Offset(0, 10),
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              Hero(
                tag: 'img-${item.id}',
                child: Image.network(
                  item.imageUrls.isNotEmpty ? item.imageUrls[0] : "",
                  width: double.infinity, height: double.infinity, fit: BoxFit.cover,
                  errorBuilder: (_,__,___) => Container(color: Colors.grey[800]),
                ),
              ),
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter, end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black45, Colors.black87],
                    stops: [0.4, 0.7, 1.0],
                  ),
                ),
              ),
              
              // ✅ FIX: INDICATOR LOVE (CODE BERSIH TANPA ANDROIDX)
              if (isFav)
                Positioned(
                  top: 16, left: 16,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4), // Background transparan
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.favorite_rounded, color: Colors.redAccent, size: 20),
                  ),
                ),

              Positioned(
                bottom: 20, left: 20, right: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Hero(
                      tag: 'title-${item.id}',
                      child: Material(
                        color: Colors.transparent,
                        child: Text(
                          item.nama,
                          style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800),
                          maxLines: 1, overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.location_on_rounded, color: accentColor, size: 16),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            item.lokasi, 
                            style: TextStyle(color: Colors.white.withAlpha(230), fontSize: 14, fontWeight: FontWeight.w500), 
                            maxLines: 1
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 16, right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withAlpha(100),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white.withAlpha(50)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text("${item.rating}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}