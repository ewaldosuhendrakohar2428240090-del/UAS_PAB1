import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/coffee_shop.dart';

class DetailScreen extends StatefulWidget {
  final CoffeeShop coffeeShop;
  final VoidCallback? onDataChanged;

  const DetailScreen({
    super.key,
    required this.coffeeShop,
    this.onDataChanged,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  void _toggleFavorite() {
    setState(() {
      widget.coffeeShop.isFavorite = !widget.coffeeShop.isFavorite;
    });
    widget.onDataChanged?.call();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.coffeeShop.isFavorite
              ? '${widget.coffeeShop.nama} ditambahkan ke Favorit'
              : '${widget.coffeeShop.nama} dihapus dari Favorit',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _toggleSave() {
    setState(() {
      widget.coffeeShop.isSaved = !widget.coffeeShop.isSaved;
    });
    widget.onDataChanged?.call();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.coffeeShop.isSaved
              ? '${widget.coffeeShop.nama} disimpan ke Bookmark'
              : '${widget.coffeeShop.nama} dihapus dari Bookmark',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _copyAddress() {
    Clipboard.setData(ClipboardData(text: widget.coffeeShop.alamat));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Alamat berhasil disalin ke clipboard'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF3E5D8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: const Color(0xFF4E342E)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF3E2723),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shop = widget.coffeeShop;

    return Scaffold(
      backgroundColor: const Color(0xFFFAF6F2),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: const Color(0xFF4E342E),
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                onPressed: _toggleFavorite,
                icon: Icon(
                  shop.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: shop.isFavorite ? Colors.redAccent : Colors.white,
                ),
                tooltip: 'Like / Favorit',
              ),
              IconButton(
                onPressed: _toggleSave,
                icon: Icon(
                  shop.isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  color: shop.isSaved ? const Color(0xFFFFD54F) : Colors.white,
                ),
                tooltip: 'Simpan / Bookmark',
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                shop.nama,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(color: Colors.black87, blurRadius: 8)],
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    shop.gambar,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.brown[100],
                      child: const Icon(Icons.local_cafe_rounded, size: 64, color: Colors.brown),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.25),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.amber[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                            const SizedBox(width: 4),
                            Text(
                              '${shop.rating} / 5.0',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Chip(
                        label: Text(shop.kecamatan),
                        backgroundColor: Colors.white,
                        side: BorderSide(color: Colors.brown.shade200),
                      ),
                      const Spacer(),
                      IconButton.filledTonal(
                        onPressed: _copyAddress,
                        icon: const Icon(Icons.copy_rounded, size: 18),
                        tooltip: 'Salin Alamat',
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Tentang Coffee Shop',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF3E2723)),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    shop.deskripsi,
                    style: TextStyle(fontSize: 14, color: Colors.grey[800], height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Informasi Lokasi & Operasional',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF3E2723)),
                          ),
                          const SizedBox(height: 10),
                          _buildInfoRow(Icons.location_on_rounded, 'Alamat Lengkap', shop.alamat),
                          _buildInfoRow(Icons.signpost_rounded, 'Nama Jalan', shop.namaJalan),
                          _buildInfoRow(Icons.markunread_mailbox_rounded, 'Kode Pos', shop.kodePos),
                          _buildInfoRow(Icons.access_time_rounded, 'Jam Buka', shop.jamBuka),
                          _buildInfoRow(Icons.payments_rounded, 'Kisaran Harga', shop.kisaranHarga),
                          _buildInfoRow(Icons.local_cafe_rounded, 'Menu Andalan', shop.menuAndalan),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Fasilitas',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF3E2723)),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: shop.fasilitas
                        .map(
                          (f) => Chip(
                            avatar: const Icon(Icons.check_circle_rounded, size: 16, color: Color(0xFF4E342E)),
                            label: Text(f, style: const TextStyle(fontSize: 12)),
                            backgroundColor: Colors.white,
                            side: BorderSide(color: Colors.brown.shade100),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
