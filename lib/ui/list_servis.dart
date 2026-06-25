import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'form_servis.dart';
import 'detail_servis.dart';
import 'package:toko_elektronik/db/db_helper.dart';
import 'package:toko_elektronik/model/servis.dart';
import 'dart:io'; // Untuk File

class ListServisPage extends StatefulWidget {
  const ListServisPage({super.key});

  @override
  State<ListServisPage> createState() => ListServisPageState();
}

class ListServisPageState extends State<ListServisPage> {
  List<Servis> listServis = [];
  List<Servis> filteredServis = [];
  DbHelper db = DbHelper();
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    // menjalankan fungsi getAllServis saat pertama kali dimuat
    _getAllServis();
  }

  void _filterServis(String query) {
    setState(() {
      searchQuery = query;
      if (query.isEmpty) {
        filteredServis = listServis;
      } else {
        filteredServis = listServis
            .where((servis) {
              final nama = servis.nama?.toLowerCase() ?? '';
              final namaBarang = servis.namaBarang?.toLowerCase() ?? '';
              final jenis = servis.jenisKerusakan?.toLowerCase() ?? '';
              final lowerQuery = query.toLowerCase();
              return nama.contains(lowerQuery) ||
                  namaBarang.contains(lowerQuery) ||
                  jenis.contains(lowerQuery);
            })
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Servis Elektronik",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            Text(
              "Kelola data servis Anda",
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [
                    colorScheme.primary.withValues(alpha: 0.16),
                    colorScheme.secondary.withValues(alpha: 0.10),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: colorScheme.outlineVariant.withValues(alpha: 0.45)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Daftar Pelanggan',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Data terbaru akan tampil di bagian atas.',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.flash_on_rounded, color: colorScheme.primary, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          'Terbaru',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              onChanged: _filterServis,
              style: GoogleFonts.poppins(color: colorScheme.onSurface),
              decoration: InputDecoration(
                hintText: 'Cari nama, barang, atau kerusakan...',
                hintStyle: GoogleFonts.poppins(color: colorScheme.onSurfaceVariant),
                prefixIcon: Icon(Icons.search, color: colorScheme.onSurfaceVariant),
                suffixIcon: Icon(Icons.tune, color: colorScheme.primary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide(color: colorScheme.outlineVariant),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide(color: colorScheme.outlineVariant),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide(color: colorScheme.primary, width: 2),
                ),
                filled: true,
                fillColor: colorScheme.surfaceContainerLow,
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              ),
            ),
          ),
          Expanded(
            child: filteredServis.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox, size: 64, color: colorScheme.onSurfaceVariant),
                        SizedBox(height: 16),
                        Text(
                          searchQuery.isEmpty ? 'Tidak ada data' : 'Tidak ada hasil pencarian',
                          style: GoogleFonts.poppins(
                            color: colorScheme.onSurfaceVariant,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: filteredServis.length,
                    itemBuilder: (context, index) {
                      Servis servis = filteredServis[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _buildServiceCard(servis, index),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(Servis servis, int index) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        _openDetailPage(servis);
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: colorScheme.surfaceContainerLow,
          border: Border.all(color: colorScheme.outlineVariant.withValues(alpha: 0.35)),
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withValues(alpha: 0.08),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header dengan Nama dan Gambar
              Row(
                children: [
                  // Gambar
                  Container(
                    width: 74,
                    height: 74,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: LinearGradient(
                        colors: [
                          colorScheme.primary.withValues(alpha: 0.18),
                          colorScheme.secondary.withValues(alpha: 0.18),
                        ],
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: servis.gambar != null && servis.gambar!.isNotEmpty
                          ? Image.file(
                              File(servis.gambar!),
                              width: 74,
                              height: 74,
                              fit: BoxFit.cover,
                              errorBuilder: (ctx, obj, str) => Container(
                                width: 74,
                                height: 74,
                                color: colorScheme.surfaceContainerHighest,
                                child: Icon(Icons.broken_image_rounded, color: colorScheme.onSurfaceVariant),
                              ),
                            )
                          : Icon(Icons.devices_rounded, color: colorScheme.primary, size: 32),
                    ),
                  ),
                  SizedBox(width: 12),
                  // Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          servis.nama ?? '',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            color: colorScheme.onSurface,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4),
                        Text(
                          servis.namaBarang ?? '',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  // Status Badge
                  Builder(
                    builder: (context) {
                      final jenis = servis.jenisKerusakan ?? '-';
                      final displayJenis = jenis.length > 15
                          ? '${jenis.substring(0, 15)}...'
                          : jenis;
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: colorScheme.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          displayJenis,
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              SizedBox(height: 12),
              // Detail Info
              _buildDetailRow(Icons.location_on, 'Alamat', servis.alamat ?? ''),
              SizedBox(height: 6),
              _buildDetailRow(Icons.phone, 'No HP', servis.noHp ?? ''),
              SizedBox(height: 12),
              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      _openDetailPage(servis);
                    },
                    icon: const Icon(Icons.visibility_rounded),
                    label: Text('Lihat', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    style: TextButton.styleFrom(foregroundColor: colorScheme.primary),
                  ),
                  SizedBox(width: 4),
                  TextButton.icon(
                    onPressed: () {
                      _openFormEdit(servis);
                    },
                    icon: const Icon(Icons.edit_rounded),
                    label: Text('Edit', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    style: TextButton.styleFrom(foregroundColor: colorScheme.primary),
                  ),
                  SizedBox(width: 4),
                  TextButton.icon(
                    onPressed: () {
                      _showDeleteDialog(servis, index);
                    },
                    icon: const Icon(Icons.delete_rounded),
                    label: Text('Hapus', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    style: TextButton.styleFrom(foregroundColor: colorScheme.error),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(icon, size: 16, color: colorScheme.primary),
        SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '$label: ',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextSpan(
                  text: value,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  void _showDeleteDialog(Servis servis, int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Hapus Data?',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Yakin ingin menghapus data ${servis.nama}? Tindakan ini tidak dapat dibatalkan.',
          style: GoogleFonts.poppins(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              _deleteServis(servis, index);
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text('Hapus'),
          ),
        ],
      ),
    );
  }

  // mengambil semua data Servis
  Future<void> refreshData() async {
    await _getAllServis();
  }

  Future<void> _getAllServis() async {
    var list = await db.getAllServis();

    setState(() {
      listServis.clear();
      list?.forEach((servis) {
        listServis.add(Servis.fromMap(servis));
      });
      listServis.sort((a, b) => (b.id ?? 0).compareTo(a.id ?? 0));
      filteredServis = List<Servis>.from(listServis);
    });
  }

  // menghapus data Servis
  Future<void> _deleteServis(Servis servis, int position) async {
    if (servis.id == null) return;
    await db.deleteServis(servis.id!);
    setState(() {
      listServis.removeWhere((item) => item.id == servis.id);
      _filterServis(searchQuery); // refresh filtered list
    });
  }

  // membuka halaman edit Servis
  Future<void> _openFormEdit(Servis servis) async {
    var result = await Navigator.push(context,
        MaterialPageRoute(builder: (context) => FormServis(servis: servis)));
    if (result == 'update') {
      await _getAllServis();
    }
  }

  // membuka halaman detail Servis
  Future<void> _openDetailPage(Servis servis) async {
    var result = await Navigator.push(context,
        MaterialPageRoute(builder: (context) => DetailPage(servis: servis)));
    if (result == 'updated') {
      await _getAllServis();
    }
  }
}