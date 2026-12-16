import 'package:flutter/material.dart';

import '../../widgets/bottom_nav.dart';
import '../koleksi/koleksi_screen.dart';
import '../menu/menu_screen.dart';

class GoogleFonts {
  static TextStyle inter({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      decoration: decoration,
    );
  }
}

class DetailPemeriksaanScreen extends StatelessWidget {
  final String tglHari;
  final String tglBulan;
  final String judul;
  final String status;
  final String beratBadan;
  final String tinggiBadan;
  final String lingkarKepala;
  final String lila;
  final String catatan;
  final String pemeriksaanBerikutnya;

  // Data balita & orang tua (dari data yang didaftarkan)
  final String namaBalita;
  final String usiaBalita;
  final String jenisKelamin;
  final String namaOrangTua;
  final String tempatTglLahir;
  final String emailOrangTua;

  // Bahan makanan yang direkomendasikan kader
  final List<String> bahanRekomendasi;

  const DetailPemeriksaanScreen({
    super.key,
    required this.tglHari,
    required this.tglBulan,
    required this.judul,
    required this.status,
    required this.beratBadan,
    required this.tinggiBadan,
    required this.lingkarKepala,
    required this.lila,
    required this.catatan,
    required this.pemeriksaanBerikutnya,
    required this.namaBalita,
    required this.usiaBalita,
    required this.jenisKelamin,
    required this.namaOrangTua,
    required this.tempatTglLahir,
    required this.emailOrangTua,
    required this.bahanRekomendasi,
  });

  /// Helper: ubah string "Ayam, Telur, Bayam" (dari database/form kader)
  /// menjadi List<String>.
  static List<String> parseBahan(String? raw) {
    if (raw == null) return const [];
    return raw
        .split(RegExp(r'[,;\n]'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  // Warna dari Figma
  static const Color primaryRed = Color(0xFFD45060);
  static const Color bgCream = Color(0xFFFCEBD5);
  static const Color bgSoftCream = Color(0xFFF7F3EC);
  static const Color chipBg = Color(0x80F88B92);
  static const Color textBlack = Color(0xFF000000);
  static const Color textGrey = Color(0xFF8F8F8F);
  static const Color textDarkDate = Color(0xFF4B5563);
  static const Color statusRed = Color(0xFFD45060);
  static const Color statusOrange = Color(0xFFF1A038);
  static const Color statusGreen = Color(0xFF76C457);

  Color _statusColor(String s) {
    switch (s) {
      case 'Stunting':
        return statusRed;
      case 'Berisiko':
        return statusOrange;
      default:
        return statusGreen;
    }
  }

  /// Jika data kosong, tampilkan "-"
  String _val(String? v) {
    final t = (v ?? '').trim();
    return t.isEmpty ? '-' : t;
  }

  /// Bahan rekomendasi kader (dibersihkan, tanpa fallback dummy)
  List<String> get _resolvedBahan {
    return bahanRekomendasi
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  void _openMenuWithIngredients(BuildContext context, List<String> ingredients) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MenuScreen(
          fromPemeriksaan: true,
          initialIngredients: ingredients,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bahan = _resolvedBahan;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  const SizedBox(height: 18),

                  _buildTopCard(),

                  const SizedBox(height: 26),

                  _buildSectionTitle('IDENTITAS BALITA & ORANG TUA'),
                  const SizedBox(height: 20),
                  _buildIdentitas(),

                  const SizedBox(height: 28),

                  _buildSectionTitle('PARAMETER ANTROPOMETRI'),
                  const SizedBox(height: 25),
                  _buildParameterRow(),
                  const SizedBox(height: 19),
                  _buildCatatanBox(),

                  const SizedBox(height: 28),

                  _buildSectionTitle('BAHAN MAKANAN YANG DIREKOMENDASIKAN'),
                  const SizedBox(height: 22),
                  if (bahan.isEmpty)
                    _buildBahanKosong()
                  else ...[
                    _buildBahanChips(context, bahan),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () =>
                              _openMenuWithIngredients(context, bahan),
                          behavior: HitTestBehavior.opaque,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Lihat resep MPASI sesuai rekomendasi',
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFFE38621),
                                  height: 12 / 10,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.arrow_forward,
                                size: 12,
                                color: Color(0xFFE38621),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 28),

                  _buildSectionTitle('KONDISI & TINDAK LANJUT'),
                  const SizedBox(height: 22),
                  _buildKondisiRow(),

                  const SizedBox(height: 140),
                ],
              ),
            ),

            // ================= BOTTOM NAV =================
            BottomNav(
              currentIndex: 3,
              onTap: (i) {
                if (i == 0) {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const KoleksiScreen()),
                  );
                } else if (i == 1) {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const MenuScreen()),
                  );
                } else if (i == 2) {
                  Navigator.of(context).popUntil((r) => r.isFirst);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _buildHeader(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;

    return Container(
      height: topPad + 150,
      decoration: const BoxDecoration(
        color: primaryRed,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: topPad + 60,
            left: 14,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              behavior: HitTestBehavior.opaque,
              child: const SizedBox(
                width: 32,
                height: 32,
                child: Icon(
                  Icons.chevron_left,
                  size: 28,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Positioned(
            top: topPad + 55,
            left: 66,
            right: 100,
            child: Text(
              'Detail Pemeriksaan',
              style: GoogleFonts.inter(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                height: 32 / 24,
              ),
            ),
          ),
          Positioned(
            top: topPad + 100,
            left: 66,
            child: Text(
              judul,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.white.withValues(alpha: 0.8),
                height: 32 / 13,
              ),
            ),
          ),
          Positioned(
            top: topPad + 80,
            right: 19,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                status,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: _statusColor(status),
                  height: 13 / 11,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= KARTU TANGGAL + JUDUL =================
  Widget _buildTopCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 31),
      child: Container(
        height: 84,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: bgCream,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              width: 59,
              height: 63,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    tglHari,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: textDarkDate,
                      height: 18 / 15,
                    ),
                  ),
                  Text(
                    tglBulan,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: textDarkDate,
                      height: 18 / 15,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    judul,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: textBlack,
                      height: 18 / 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Diperiksa oleh kader posyandu',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: textBlack.withValues(alpha: 0.25),
                      height: 15 / 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= SECTION TITLE =================
  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: primaryRed,
          height: 15 / 12,
        ),
      ),
    );
  }

  // ================= IDENTITAS =================
  Widget _buildIdentitas() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildField('Nama Lengkap', _val(namaBalita))),
              Expanded(child: _buildField('Usia', _val(usiaBalita))),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                  child: _buildField('Jenis Kelamin', _val(jenisKelamin))),
              Expanded(
                  child: _buildField('Nama Orang Tua', _val(namaOrangTua))),
            ],
          ),
          const SizedBox(height: 14),
          _buildField('Tempat & Tgl Lahir', _val(tempatTglLahir)),
          const SizedBox(height: 14),
          _buildField('Email', _val(emailOrangTua)),
        ],
      ),
    );
  }

  Widget _buildField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: textGrey,
            height: 12 / 10,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: textBlack,
            height: 15 / 12,
          ),
        ),
      ],
    );
  }

  // ================= PARAMETER ANTROPOMETRI =================
  Widget _buildParameterRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _buildParamCard(beratBadan, 'BB (kg)')),
          const SizedBox(width: 12),
          Expanded(child: _buildParamCard(tinggiBadan, 'TB (cm)')),
          const SizedBox(width: 12),
          Expanded(child: _buildParamCard(lingkarKepala, 'LK (cm)')),
          const SizedBox(width: 12),
          Expanded(child: _buildParamCard(lila, 'LiLA (cm)')),
        ],
      ),
    );
  }

  Widget _buildParamCard(String value, String label) {
    return Container(
      constraints: const BoxConstraints(minHeight: 50),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: bgSoftCream,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: textBlack,
                height: 19 / 16,
              ),
            ),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              maxLines: 1,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: textGrey,
                height: 12 / 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= CATATAN BOX =================
  Widget _buildCatatanBox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(15, 14, 15, 14),
        decoration: BoxDecoration(
          color: bgSoftCream,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          'Catatan: ${_val(catatan)}',
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: textBlack,
            height: 15 / 12,
          ),
        ),
      ),
    );
  }

  // ================= BAHAN CHIPS =================
  Widget _buildBahanChips(BuildContext context, List<String> bahan) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Wrap(
        spacing: 12,
        runSpacing: 11,
        children: bahan.map((b) {
          return GestureDetector(
            onTap: () => _openMenuWithIngredients(context, [b]),
            child: Container(
              constraints: const BoxConstraints(minWidth: 82.45),
              height: 31.51,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: chipBg,
                border: Border.all(color: primaryRed, width: 0.5),
                borderRadius: BorderRadius.circular(31.5),
              ),
              child: Text(
                b,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(
                  fontSize: 12.6,
                  fontWeight: FontWeight.w600,
                  color: textBlack,
                  height: 15 / 12.6,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBahanKosong() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        'Belum ada rekomendasi dari kader',
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: textGrey,
          height: 15 / 12,
        ),
      ),
    );
  }

  // ================= KONDISI & TINDAK LANJUT =================
  Widget _buildKondisiRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
<<<<<<< HEAD
          Expanded(child: _buildKondisiField('Kondisi Balita', _val(status))),
          Expanded(
            child: _buildKondisiField(
              'Pemeriksaan Berikutnya',
              _val(pemeriksaanBerikutnya),
            ),
          ),
=======
          Expanded(child: _buildKondisiField('Kondisi Balita', status)),
>>>>>>> nilam
        ],
      ),
    );
  }

  Widget _buildKondisiField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: textGrey,
            height: 12 / 10,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: textBlack,
            height: 15 / 12,
          ),
        ),
      ],
    );
  }
}