import 'package:flutter/material.dart';

// ---- Grid Menu Item Widget ----
class GridMenuItem extends StatelessWidget { // Asumsi nama class Anda
  final IconData icon;
  final String label;

  const GridMenuItem({required this.icon, required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.amberAccent, 
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        // === PERUBAHAN UTAMA: Tambahkan crossAxisAlignment.center ===
        crossAxisAlignment: CrossAxisAlignment.center, 
        mainAxisAlignment: MainAxisAlignment.center, // Opsional: Untuk mengatur secara vertikal di tengah
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.black.withOpacity(0.1),
            child: Icon(icon, color: Colors.black),
          ),
          const SizedBox(height: 6),
          Text(
            label, 
            style: const TextStyle(
                fontSize: 16, 
                fontWeight: FontWeight.bold, 
                color: Colors.white
            ),
          ),
        ],
      ),
    );
  }
}