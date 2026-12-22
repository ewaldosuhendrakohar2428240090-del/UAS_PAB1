import 'package:flutter/material.dart';
import '../data/coffee_shop_data.dart';
import '../models/coffee_shop.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatefulWidget {
  final VoidCallback onDataChanged;

  const FavoriteScreen({super.key, required this.onDataChanged});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  Widget _buildList(List<CoffeeShop> items, {required bool isSavedTab}) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSavedTab ? Icons.bookmark_border_rounded : Icons.favorite_border_rounded,
              size: 64,
              color: Colors.brown[200],
            ),
            const SizedBox(height: 12),
            Text(
              isSavedTab ? 'Belum ada coffee shop disimpan' : 'Belum ada coffee shop favorit',
              style: TextStyle(fontSize: 16, color: Colors.grey[700], fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              isSavedTab
                  ? 'Ketuk ikon bookmark pada kartu atau halaman detail.'
                  : 'Ketuk ikon hati pada kartu atau halaman detail.',
              style: TextStyle(fontSize: 13, color: Colors.grey[500]),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final shop = items[index];
        return Card(
          color: Colors.white,
          margin: const EdgeInsets.only(bottom: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListTile(
            contentPadding: const EdgeInsets.all(10),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                shop.gambar,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 64,
                  height: 64,
                  color: Colors.brown[100],
                  child: const Icon(Icons.local_cafe_rounded, color: Colors.brown),
                ),
              ),
            ),
            title: Text(
              shop.nama,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF3E2723)),
            ),
            subtitle: Text('${shop.namaJalan} • ${shop.jamBuka}'),
            trailing: IconButton(
              icon: Icon(
                isSavedTab ? Icons.bookmark_remove_rounded : Icons.favorite_rounded,
                color: isSavedTab ? const Color(0xFFC67C4E) : Colors.redAccent,
              ),
              onPressed: () {
                setState(() {
                  if (isSavedTab) {
                    shop.isSaved = false;
                  } else {
                    shop.isFavorite = false;
                  }
                });
                widget.onDataChanged();
              },
            ),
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
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final favorites = coffeeShopList.where((shop) => shop.isFavorite).toList();
    final saved = coffeeShopList.where((shop) => shop.isSaved).toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFFAF6F2),
        appBar: AppBar(
          title: const Text('Koleksi Saya'),
          backgroundColor: const Color(0xFF4E342E),
          foregroundColor: Colors.white,
          bottom: const TabBar(
            indicatorColor: Color(0xFFFFD54F),
            labelColor: Colors.white,
            unselectedLabelColor: Color(0xFFD7CCC8),
            tabs: [
              Tab(icon: Icon(Icons.favorite_rounded), text: 'Favorit'),
              Tab(icon: Icon(Icons.bookmark_rounded), text: 'Disimpan'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildList(favorites, isSavedTab: false),
            _buildList(saved, isSavedTab: true),
          ],
        ),
      ),
    );
  }
}
