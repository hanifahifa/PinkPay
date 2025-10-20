import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddTransactionSheet extends StatelessWidget {
  final String type; // 'income' atau 'expense'

  const AddTransactionSheet({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 🔹 Blur background
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(color: Colors.black.withOpacity(0.2)),
        ),

        // 🔹 Bottom Sheet konten
        DraggableScrollableSheet(
          initialChildSize: 0.8,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: const BoxDecoration(
                color: Color(0xFFFFF0F5),
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 60,
                        height: 5,
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ChoiceChip(
                          label: const Text('Income'),
                          selected: type == 'income',
                          selectedColor: const Color(0xFFE75480),
                          onSelected: (_) {},
                          labelStyle: GoogleFonts.poppins(
                            color: type == 'income'
                                ? Colors.white
                                : const Color(0xFFE75480),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ChoiceChip(
                          label: const Text('Expense'),
                          selected: type == 'expense',
                          selectedColor: const Color(0xFFE75480),
                          onSelected: (_) {},
                          labelStyle: GoogleFonts.poppins(
                            color: type == 'expense'
                                ? Colors.white
                                : const Color(0xFFE75480),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Form
                    _buildTextField('Date', 'dd/mm/yyyy', Icons.calendar_today),
                    _buildTextField('Amount', 'Rp 0'),
                    _buildTextField('Category', 'Select category', Icons.list),
                    _buildTextField('Note', 'Value', null, 3),

                    const SizedBox(height: 20),
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE75480),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 60, vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Submit',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTextField(String label, String hint,
      [IconData? icon, int maxLines = 1]) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFFE75480),
                  fontSize: 14)),
          const SizedBox(height: 6),
          TextField(
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: icon != null ? Icon(icon, color: Colors.pink) : null,
              filled: true,
              fillColor: Colors.white,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
