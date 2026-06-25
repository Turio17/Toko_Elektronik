class Servis {
  int? id;
  String? nama;
  String? alamat;
  String? noHp;
  String? namaBarang;
  String? jenisKerusakan;
  String? kategoriBarang;
  String? kategoriKerusakan;
  String? tanggalMasuk;
  String? jamMasuk;
  String? hariMasuk;
  String? gambar;

  Servis({
    this.id,
    this.nama,
    this.alamat,
    this.noHp,
    this.namaBarang,
    this.jenisKerusakan,
    this.kategoriBarang,
    this.kategoriKerusakan,
    this.tanggalMasuk,
    this.jamMasuk,
    this.hariMasuk,
    this.gambar,
  });

  Map<String, dynamic> toMap() {
    var map = <String, dynamic>{};
    if (id != null) map['id'] = id;
    map['nama'] = nama;
    map['alamat'] = alamat;
    map['noHp'] = noHp;
    map['namaBarang'] = namaBarang;
    map['jenisKerusakan'] = jenisKerusakan;
    map['kategoriBarang'] = kategoriBarang;
    map['kategoriKerusakan'] = kategoriKerusakan;
    map['tanggalMasuk'] = tanggalMasuk;
    map['jamMasuk'] = jamMasuk;
    map['hariMasuk'] = hariMasuk;
    map['gambar'] = gambar;
    return map;
  }

  Servis.fromMap(Map<String, dynamic> map) {
    id = map['id'];
    nama = map['nama'];
    alamat = map['alamat'];
    noHp = map['noHp'];
    namaBarang = map['namaBarang'];
    jenisKerusakan = map['jenisKerusakan'];
    kategoriBarang = map['kategoriBarang'];
    kategoriKerusakan = map['kategoriKerusakan'];
    tanggalMasuk = map['tanggalMasuk'];
    jamMasuk = map['jamMasuk'];
    hariMasuk = map['hariMasuk'];
    gambar = map['gambar'];
  }
}