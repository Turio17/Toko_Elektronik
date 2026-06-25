import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toko_elektronik/db/db_helper.dart';
import 'package:toko_elektronik/model/servis.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class FormServis extends StatefulWidget {
  final Servis? servis;
  final Future<void> Function()? onSaved;
  final VoidCallback? onCancelled;

  const FormServis({super.key, this.servis, this.onSaved, this.onCancelled});

  @override
  State<FormServis> createState() => _FormServisState();
}

class _FormServisState extends State<FormServis> {
  DbHelper db = DbHelper();
  File? _imageFile;
  final picker = ImagePicker();

  static const List<String> _barangKategori = [
    'Laptop',
    'Smartphone',
    'Printer',
    'TV/Monitor',
    'Kulkas',
    'Mesin Cuci',
  ];

  static const Map<String, List<String>> _kerusakanKategori = {
    'Laptop': ['Layar rusak', 'Baterai cepat habis', 'Keyboard bermasalah', 'Tidak menyala', 'Overheating'],
    'Smartphone': ['Layar retak', 'Baterai drop', 'Port charging rusak', 'Speaker tidak bunyi', 'Tidak bisa menyala'],
    'Printer': ['Tidak bisa print', 'Tinta habis', 'Kertas macet', 'Error ink', 'Head printer rusak'],
    'TV/Monitor': ['Layar blank', 'Warna tidak normal', 'Tidak ada suara', 'Port HDMI rusak', 'Power tidak stabil'],
    'Kulkas': ['Tidak dingin', 'Bocor air', 'Kompressor berisik', 'Lampu mati', 'Sensor rusak'],
    'Mesin Cuci': ['Tidak masuk air', 'Berisik', 'Tidak bisa spin', 'Tidak mau menyala', 'Saluran bocor'],
  };

  TextEditingController? name;
  TextEditingController? alamat;
  TextEditingController? noHp;
  TextEditingController? namaBarang;
  TextEditingController? jenisKerusakan;
  TextEditingController? gambar;

  String? _selectedBarang;
  String? _selectedKerusakan;
  late DateTime _waktuMasuk;

  @override
  void initState() {
    name = TextEditingController(
        text: widget.servis == null ? '' : widget.servis!.nama);
    alamat = TextEditingController(
        text: widget.servis == null ? '' : widget.servis!.alamat);
    noHp = TextEditingController(
        text: widget.servis == null ? '' : widget.servis!.noHp);
    namaBarang = TextEditingController(
        text: widget.servis == null ? '' : widget.servis!.namaBarang);
    jenisKerusakan = TextEditingController(
        text: widget.servis == null ? '' : widget.servis!.jenisKerusakan);
    gambar = TextEditingController(
        text: widget.servis == null ? '' : widget.servis!.gambar);
    _waktuMasuk = DateTime.now();
    _selectedBarang = widget.servis?.kategoriBarang ?? _barangKategori.first;
    _selectedKerusakan = widget.servis?.kategoriKerusakan ?? _kerusakanKategori[_selectedBarang!]!.first;
    super.initState();
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      if (!mounted) return;
      setState(() {
        _imageFile = File(pickedFile.path);
        gambar!.text = pickedFile.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.servis == null ? 'Tambah Servis' : 'Edit Servis',
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
            ),
            Text(
              'Isi form di bawah dengan lengkap',
              style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          // Image Section
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    'Foto Barang/Kerusakan',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: _imageFile != null
                        ? Image.file(_imageFile!, height: 200, width: double.infinity, fit: BoxFit.cover)
                        : (widget.servis != null &&
                                widget.servis!.gambar != null &&
                                widget.servis!.gambar!.isNotEmpty &&
                                File(widget.servis!.gambar!).existsSync()
                            ? Image.file(File(widget.servis!.gambar!),
                                height: 200, width: double.infinity, fit: BoxFit.cover)
                            : Container(
                                height: 200,
                                width: double.infinity,
                                color: Color.fromARGB(26, 99, 102, 241),
                                child: Icon(Icons.image_not_supported,
                                    size: 50, color: Color(0xFF6366F1)),
                              )),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => _pickImage(ImageSource.gallery),
                        icon: Icon(Icons.photo_library),
                        label: Text("Galeri"),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () => _pickImage(ImageSource.camera),
                        icon: Icon(Icons.camera_alt),
                        label: Text("Kamera"),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          // Form Section
          Card(
            elevation: 2,
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    'Informasi Pelanggan',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: 16),
                  _buildTextField(
                    controller: name,
                    label: 'Nama Pelanggan',
                    icon: Icons.person,
                    hint: 'Masukkan nama...',
                  ),
                  SizedBox(height: 12),
                  _buildTextField(
                    controller: noHp,
                    label: 'No. HP',
                    icon: Icons.phone,
                    hint: 'Masukkan nomor HP...',
                    keyboardType: TextInputType.phone,
                  ),
                  SizedBox(height: 12),
                  _buildTextField(
                    controller: alamat,
                    label: 'Alamat',
                    icon: Icons.location_on,
                    hint: 'Masukkan alamat...',
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          // Device Section
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    'Informasi Barang',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    key: ValueKey('barang-$_selectedBarang'),
                    initialValue: _selectedBarang,
                    decoration: _inputDecoration('Kategori Barang', Icons.devices_rounded, 'Pilih jenis barang...'),
                    items: _barangKategori
                        .map((item) => DropdownMenuItem(value: item, child: Text(item, style: GoogleFonts.poppins())))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedBarang = value ?? _barangKategori.first;
                        final options = _kerusakanKategori[_selectedBarang!] ?? [];
                        if (!options.contains(_selectedKerusakan)) {
                          _selectedKerusakan = options.isNotEmpty ? options.first : null;
                        }
                      });
                    },
                  ),
                  SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    key: ValueKey('kerusakan-$_selectedKerusakan'),
                    initialValue: _selectedKerusakan,
                    decoration: _inputDecoration('Kategori Kerusakan', Icons.warning_amber_rounded, 'Pilih jenis kerusakan...'),
                    items: (_kerusakanKategori[_selectedBarang ?? _barangKategori.first] ?? [])
                        .map((item) => DropdownMenuItem(value: item, child: Text(item, style: GoogleFonts.poppins())))
                        .toList(),
                    onChanged: (value) => setState(() => _selectedKerusakan = value),
                  ),
                  SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: _infoChip(Icons.calendar_today_rounded, _formatDate(_waktuMasuk))),
                            const SizedBox(width: 8),
                            Expanded(child: _infoChip(Icons.access_time_rounded, _formatTime(_waktuMasuk))),
                          ],
                        ),
                        const SizedBox(height: 8),
                        _infoChip(Icons.today_rounded, _hariNama(_waktuMasuk)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24),
          // Submit Button
          ElevatedButton(
            onPressed: () {
              upsertServis();
            },
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 14),
              backgroundColor: const Color(0xFF10B981),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              widget.servis == null ? 'Simpan' : 'Perbarui',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          SizedBox(height: 16),
          OutlinedButton(
            onPressed: () {
              if (widget.onCancelled != null) {
                widget.onCancelled!();
              } else {
                Navigator.pop(context);
              }
            },
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 14),
              foregroundColor: const Color(0xFFEF4444),
              side: const BorderSide(color: Color(0xFFEF4444), width: 1.2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Batal',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon, String hint) {
    final colorScheme = Theme.of(context).colorScheme;

    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: colorScheme.primary),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colorScheme.primary, width: 2),
      ),
      filled: true,
      fillColor: colorScheme.surfaceContainerLow,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colorScheme.primary),
          const SizedBox(width: 6),
          Flexible(child: Text(text, style: GoogleFonts.poppins(fontSize: 11, color: colorScheme.onSurface))),
        ],
      ),
    );
  }

  String _formatDate(DateTime value) {
    return '${value.day.toString().padLeft(2, '0')}/${value.month.toString().padLeft(2, '0')}/${value.year}';
  }

  String _formatTime(DateTime value) {
    return '${value.hour.toString().padLeft(2, '0')}:${value.minute.toString().padLeft(2, '0')}';
  }

  String _hariNama(DateTime value) {
    const names = ['Minggu', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu'];
    return 'Hari: ${names[value.weekday % 7]}';
  }

  Widget _buildTextField({
    required TextEditingController? controller,
    required String label,
    required IconData icon,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: GoogleFonts.poppins(color: colorScheme.onSurface),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintStyle: GoogleFonts.poppins(color: colorScheme.onSurfaceVariant),
        labelStyle: GoogleFonts.poppins(color: colorScheme.onSurfaceVariant),
        prefixIcon: Icon(icon, color: colorScheme.primary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        filled: true,
        fillColor: colorScheme.surfaceContainerLow,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  Future<void> upsertServis() async {
    // Validasi
    if (name!.text.isEmpty ||
        alamat!.text.isEmpty ||
        noHp!.text.isEmpty ||
        _selectedBarang == null ||
        _selectedKerusakan == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Semua field harus diisi!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    String? finalImagePath = gambar!.text;

    if (_imageFile != null) {
      final directory = await getApplicationDocumentsDirectory();
      final fileName = p.basename(_imageFile!.path);
      final savedImage = await _imageFile!.copy('${directory.path}/$fileName');
      finalImagePath = savedImage.path;
    }

    if (widget.servis != null) {
      // Update
      await db.updateServis(Servis(
        id: widget.servis!.id,
        nama: name!.text,
        alamat: alamat!.text,
        noHp: noHp!.text,
        namaBarang: _selectedBarang,
        jenisKerusakan: _selectedKerusakan,
        kategoriBarang: _selectedBarang,
        kategoriKerusakan: _selectedKerusakan,
        tanggalMasuk: _formatDate(_waktuMasuk),
        jamMasuk: _formatTime(_waktuMasuk),
        hariMasuk: _hariNama(_waktuMasuk),
        gambar: finalImagePath,
      ));
      if (!mounted) return;
      if (widget.onSaved != null) {
        await widget.onSaved!();
      } else {
        Navigator.pop(context, 'update');
      }
    } else {
      // Save
      await db.saveServis(Servis(
        nama: name!.text,
        alamat: alamat!.text,
        noHp: noHp!.text,
        namaBarang: _selectedBarang,
        jenisKerusakan: _selectedKerusakan,
        kategoriBarang: _selectedBarang,
        kategoriKerusakan: _selectedKerusakan,
        tanggalMasuk: _formatDate(_waktuMasuk),
        jamMasuk: _formatTime(_waktuMasuk),
        hariMasuk: _hariNama(_waktuMasuk),
        gambar: finalImagePath,
      ));
      if (!mounted) return;
      if (widget.onSaved != null) {
        await widget.onSaved!();
      } else {
        Navigator.pop(context, 'save');
      }
    }
  }
}