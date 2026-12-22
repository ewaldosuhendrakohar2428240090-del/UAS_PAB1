import 'package:flutter/material.dart';
import '../data/coffee_shop_data.dart';
import '../models/coffee_shop.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final VoidCallback onDataChanged;

  const SearchScreen({super.key, required this.onDataChanged});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<CoffeeShop> _filteredList = coffeeShopList;

  void _onSearch(String query) {
    final q = query.toLowerCase().trim();
    setState(() {
      if (q.isEmpty) {
        _filteredList = coffeeShopList;
      } else {
        _filteredList = coffeeShopList.where((shop) {
          return shop.nama.toLowerCase().contains(q) ||
              shop.namaJalan.toLowerCase().contains(q) ||
              shop.kecamatan.toLowerCase().contains(q) ||
              shop.kodePos.contains(q);
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF6F2),
      appBar: AppBar(
        title: const Text('Cari Coffee Shop'),
        backgroundColor: const Color(0xFF4E342E),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearch,
              decoration: InputDecoration(
                hintText: 'Cari nama, jalan, kecamatan, atau kode pos...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _searchController.clear();
                          _onSearch('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${_filteredList.length} hasil ditemukan',
                style: TextStyle(fontSize: 13, color: Colors.grey[700], fontWeight: FontWeight.w500),
              ),
            ),
          ),
          Expanded(
            child: _filteredList.isEmpty
                ? const Center(
                    child: Text('Coffee shop tidak ditemukan.'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    itemCount: _filteredList.length,
                    itemBuilder: (context, index) {
                      final shop = _filteredList[index];
                      return Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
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
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text(
                                '${shop.namaJalan}, ${shop.kecamatan} (${shop.kodePos})',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  const Icon(Icons.star_rounded, color: Colors.amber, size: 15),
                                  const SizedBox(width: 4),
                                  Text('${shop.rating}  •  ${shop.jamBuka}'),
                                ],
                              ),
                            ],
                          ),
                          trailing: IconButton(
                            icon: Icon(
                              shop.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                              color: shop.isFavorite ? Colors.redAccent : Colors.grey,
                            ),
                            onPressed: () {
                              setState(() {
                                shop.isFavorite = !shop.isFavorite;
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
                  ),
          ),
        ],
      ),
    );
  }
}
