import 'package:flutter/material.dart';
import 'add_transaction_page.dart';
import 'history_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 32),
              _buildSaldoCard(),
              const SizedBox(height: 32),
              _buildTargetTabungan(),
              const SizedBox(height: 32),
              const Text(
                'You might need',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _ProductCard(
                      imagePath: 'assets/tambahtransaksi.jpg',
                      title: 'Add Transaction',
                      backgroundColor: const Color(0xFFFFC0CB),
                      buttonIcon: Icons.add_rounded,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AddTransactionPage(),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ProductCard(
                      imagePath: 'assets/history.jpg',
                      title: 'History',
                      backgroundColor: const Color(0xFFFFDAB9),
                      buttonIcon: Icons.history_rounded,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const HistoryPage()),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============= WIDGET TERPISAH UNTUK BAGIAN BERULANG =============
  Widget _buildHeader() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Text(
        'Dompetku',
        style: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        ),
      ),
      Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1), // warna bayangan
              blurRadius: 8, // seberapa lembut bayangannya
              offset: Offset(0, 4), // arah bayangannya (x, y)
            ),
          ],
        ),
        child: const Icon(
          Icons.notifications_none_rounded,
          color: Colors.black87,
        ),
      ),
    ],
  );

  Widget _buildSaldoCard() => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(28),
    decoration: BoxDecoration(
      color: const Color(0xFFFF69B4),
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1), // warna bayangan
          blurRadius: 8, // seberapa lembut bayangannya
          offset: Offset(0, 9), // arah bayangannya (x, y)
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Total Saldo',
          style: TextStyle(
            fontSize: 14,
            color: Colors.white.withOpacity(0.9),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Rp 1.200.000',
          style: TextStyle(
            fontSize: 38,
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: _saldoInfo(Icons.arrow_downward, 'Masuk', 'Rp 2.5jt'),
            ),
            Expanded(
              child: _saldoInfo(Icons.arrow_upward, 'Keluar', 'Rp 1.3jt'),
            ),
          ],
        ),
      ],
    ),
  );

  Widget _saldoInfo(IconData icon, String label, String value) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          _iconBox(icon),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withOpacity(0.85),
            ),
          ),
        ],
      ),
      const SizedBox(height: 6),
      Text(
        value,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );

  Widget _iconBox(IconData icon) => Container(
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.25),
      borderRadius: BorderRadius.circular(6),
    ),
    child: Icon(icon, color: Colors.white, size: 14),
  );

  Widget _buildTargetTabungan() => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: const Color(0xFFF8F8F8),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _rowText('Target Tabungan', '60%'),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: const LinearProgressIndicator(
            value: 0.6,
            minHeight: 6,
            backgroundColor: Colors.white,
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF69B4)),
          ),
        ),
        const SizedBox(height: 10),
        _rowText('Rp 3jt', 'Target: Rp 5jt', small: true),
      ],
    ),
  );

  Widget _rowText(String left, String right, {bool small = false}) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        left,
        style: TextStyle(
          fontSize: small ? 13 : 16,
          color: Colors.black54,
          fontWeight: small ? FontWeight.w500 : FontWeight.w700,
        ),
      ),
      Text(
        right,
        style: TextStyle(
          fontSize: small ? 13 : 16,
          color: small ? Colors.black54 : const Color(0xFFFF69B4),
          fontWeight: small ? FontWeight.w500 : FontWeight.w700,
        ),
      ),
    ],
  );
}

// ===================== PRODUCT CARD (tetap sama) =====================
class _ProductCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final Color backgroundColor;
  final VoidCallback onTap;
  final IconData buttonIcon;

  const _ProductCard({
    required this.imagePath,
    required this.title,
    required this.backgroundColor,
    required this.onTap,
    required this.buttonIcon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Center(
                    child: Icon(
                      Icons.image_outlined,
                      size: 48,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF69B4),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(buttonIcon, color: Colors.white, size: 20),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
