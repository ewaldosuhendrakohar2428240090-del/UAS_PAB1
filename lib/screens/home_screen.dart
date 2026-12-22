import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../data/coffee_shop_data.dart';
import '../models/coffee_shop.dart';
import '../widgets/coffee_shop_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final VoidCallback onDataChanged;

  const HomeScreen({
    super.key,
    required this.userName,
    required this.onDataChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedKecamatan = 'Semua';

  List<String> get _kecamatanList {
    final set = coffeeShopList.map((e) => e.kecamatan).toSet().toList()..sort();
    return ['Semua', ...set];
  }

  List<CoffeeShop> get _filteredShops {
    if (_selectedKecamatan == 'Semua') return coffeeShopList;
    return coffeeShopList.where((s) => s.kecamatan == _selectedKecamatan).toList();
  }

  void _toggleFavorite(CoffeeShop shop) {
    setState(() {
      shop.isFavorite = !shop.isFavorite;
    });
    widget.onDataChanged();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          shop.isFavorite
              ? '${shop.nama} ditambahkan ke Favorit'
              : '${shop.nama} dihapus dari Favorit',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _toggleSave(CoffeeShop shop) {
    setState(() {
      shop.isSaved = !shop.isSaved;
    });
    widget.onDataChanged();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          shop.isSaved
              ? '${shop.nama} disimpan ke Bookmark'
              : '${shop.nama} dihapus dari Bookmark',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shops = _filteredShops;

    return Scaffold(
      backgroundColor: const Color(0xFFFAF6F2),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Halo, ${widget.userName}',
              style: const TextStyle(fontSize: 13, color: Color(0xFFE6CCB2)),
            ),
            const Text(
              'Coffee Shop Palembang',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF4E342E),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 54,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemCount: _kecamatanList.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final kec = _kecamatanList[index];
                final isSelected = kec == _selectedKecamatan;
                return ChoiceChip(
                  label: Text(kec),
                  selected: isSelected,
                  selectedColor: const Color(0xFF4E342E),
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF4E342E),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                  onSelected: (_) {
                    setState(() {
                      _selectedKecamatan = kec;
                    });
                  },
                );
              },
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWebLayout = kIsWeb || constraints.maxWidth >= 800;
                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isWebLayout ? 4 : 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: isWebLayout ? 0.85 : 0.76,
                  ),
              itemCount: shops.length,
              itemBuilder: (context, index) {
                final shop = shops[index];
                return CoffeeShopCard(
                  coffeeShop: shop,
                  onToggleFavorite: () => _toggleFavorite(shop),
                  onToggleSave: () => _toggleSave(shop),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(
                          coffeeShop: shop,
                          onDataChanged: () {
                            setState(() {});
                            widget.onDataChanged();
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
        ],
      ),
    );
  }
}
