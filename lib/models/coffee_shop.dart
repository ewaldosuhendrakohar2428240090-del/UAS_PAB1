class CoffeeShop {
  final String id;
  final String nama;
  final String gambar;
  final double rating;
  final String alamat;
  final String namaJalan;
  final String kodePos;
  final String kecamatan;
  final String jamBuka;
  final String kisaranHarga;
  final String menuAndalan;
  final List<String> fasilitas;
  final String deskripsi;
  bool isFavorite;
  bool isSaved;

  CoffeeShop({
    required this.id,
    required this.nama,
    required this.gambar,
    required this.rating,
    required this.alamat,
    required this.namaJalan,
    required this.kodePos,
    required this.kecamatan,
    required this.jamBuka,
    required this.kisaranHarga,
    required this.menuAndalan,
    required this.fasilitas,
    required this.deskripsi,
    this.isFavorite = false,
    this.isSaved = false,
  });
}
