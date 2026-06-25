import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toko_elektronik/model/servis.dart';
import 'form_servis.dart';

class DetailPage extends StatefulWidget {
  final Servis? servis;

  const DetailPage({super.key, this.servis});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Detail Servis",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            Text(
              "Informasi lengkap servis elektronik",
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: widget.servis?.gambar != null &&
                      widget.servis!.gambar!.isNotEmpty
                  ? Image.file(
                      File(widget.servis!.gambar!),
                      width: double.infinity,
                      height: 300,
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, obj, str) => Container(
                        width: double.infinity,
                        height: 300,
                        color: Colors.grey.shade200,
                        child: Icon(Icons.broken_image,
                            size: 60, color: Colors.grey),
                      ),
                    )
                  : Container(
                      width: double.infinity,
                      height: 300,
                      decoration: BoxDecoration(
                        color: Color.fromARGB(26, 99, 102, 241),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.devices,
                          size: 80, color: Color(0xFF6366F1)),
                    ),
            ),
            SizedBox(height: 24),

            // Nama Barang & Status Badge
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.servis?.namaBarang ?? '-',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      SizedBox(height: 8),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Color.fromARGB(26, 99, 102, 241),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          widget.servis?.jenisKerusakan ?? '-',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Color(0xFF6366F1),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),

            // Detail Information
            Text(
              'Informasi Pelanggan',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 16),

            // Nama Pelanggan
            _buildDetailCard(
              icon: Icons.person,
              label: 'Nama Pelanggan',
              value: widget.servis?.nama ?? '-',
            ),
            SizedBox(height: 12),

            // Nomor HP
            _buildDetailCard(
              icon: Icons.phone,
              label: 'Nomor HP',
              value: widget.servis?.noHp ?? '-',
            ),
            SizedBox(height: 12),

            // Alamat
            _buildDetailCard(
              icon: Icons.location_on,
              label: 'Alamat',
              value: widget.servis?.alamat ?? '-',
              isExpandable: true,
            ),
            SizedBox(height: 12),

            // Jenis Barang (Full)
            _buildDetailCard(
              icon: Icons.devices,
              label: 'Jenis Barang',
              value: widget.servis?.namaBarang ?? '-',
            ),
            SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _openFormEdit();
                    },
                    icon: Icon(Icons.edit),
                    label: Text('Edit'),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      backgroundColor: Color(0xFF6366F1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back),
                    label: Text('Kembali'),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: Color(0xFF6366F1)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String label,
    required String value,
    bool isExpandable = false,
  }) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFF6366F1), size: 20),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                  maxLines: isExpandable ? null : 1,
                  overflow:
                      isExpandable ? TextOverflow.visible : TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _openFormEdit() async {
    var result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FormServis(servis: widget.servis),
      ),
    );
    if (!mounted) return;
    if (result == 'update') {
      Navigator.pop(context, 'updated');
    }
  }
}