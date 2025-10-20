import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TransactionSection extends StatelessWidget {
  const TransactionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Judul section
        Text(
          'Transaction History',
          style: GoogleFonts.poppins(
            color: const Color(0xFFE75480),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),

        // Kartu daftar transaksi
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFFCE4EC),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              _transactionItem(
                icon: Icons.arrow_downward,
                title: 'Top Up',
                date: 'Oct 12, 2025',
                amount: '+Rp150.000',
                isIncome: true,
              ),
              const SizedBox(height: 8),
              _transactionItem(
                icon: Icons.local_cafe_outlined,
                title: 'Coffee',
                date: 'Oct 10, 2025',
                amount: '-Rp25.000',
                isIncome: false,
              ),
              const SizedBox(height: 8),
              _transactionItem(
                icon: Icons.directions_bus_outlined,
                title: 'Transport',
                date: 'Oct 09, 2025',
                amount: '-Rp10.000',
                isIncome: false,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Widget item transaksi
  Widget _transactionItem({
    required IconData icon,
    required String title,
    required String date,
    required String amount,
    required bool isIncome,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundColor: const Color(0xFFFFC1D6),
              radius: 22,
              child: Icon(icon, color: const Color(0xFFE75480)),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF3C3C3C),
                  ),
                ),
                Text(
                  date,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: const Color(0xFF8A8A8A),
                  ),
                ),
              ],
            ),
          ],
        ),
        Text(
          amount,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isIncome
                ? const Color(0xFF43A047) // hijau utk income
                : const Color(0xFFD32F2F), // merah utk expense
          ),
        ),
      ],
    );
  }
}
