import 'package:flutter/material.dart';
import '../models/transaction.dart';

class TransactionItem extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    // Tentukan warna ikon dan latar belakang card
    final isIncome = transaction.amount.startsWith('+');
    
    // Warna yang digunakan untuk dark mode:
    const Color cardBgColor = Color.fromARGB(255, 24, 24, 24); // Abu-abu sangat gelap (Hampir Hitam)
    const Color iconBgColor = Color(0xFF1E88E5); // Biru (untuk stabilitas)
    const Color textColor = Colors.white70; // Teks subtitle sedikit meredup

    return Card(
      elevation: 0, // Menghilangkan bayangan
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), // Sudut lebih melengkung
      margin: const EdgeInsets.only(bottom: 12), // Jarak antar item
      // === Perubahan 1: Background Card menjadi abu-abu gelap ===
      color: cardBgColor, 
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        
        // === Perubahan 2: Mengganti Leading dengan CircleAvatar untuk Icon lebih menonjol ===
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isIncome ? Colors.green.shade700.withOpacity(0.2) : iconBgColor.withOpacity(0.2), // Latar belakang ikon
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            // Ikon berdasarkan kategori, jika tidak ada, gunakan default
            _getCategoryIcon(transaction.category), 
            color: isIncome ? Colors.greenAccent : iconBgColor,
            size: 20,
          ),
        ),
        
        // === Perubahan 3: Judul Teks (Putih) ===
        title: Text(
          transaction.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        
        // === Perubahan 4: Subtitle (Abu-abu Muda) ===
        subtitle: Text(
          transaction.category,
          style: const TextStyle(
            color: textColor,
          ),
        ),
        
        // === Perubahan 5: Trailing (Warna dan Font yang Lebih Tebal) ===
        trailing: Text(
          transaction.amount,
          style: TextStyle(
            color: isIncome ? Colors.greenAccent : Colors.redAccent, // Warna yang lebih cerah
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
  
  // Fungsi Helper untuk menentukan Ikon berdasarkan Kategori
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Food':
        return Icons.fastfood_outlined;
      case 'Travel':
        return Icons.flight_takeoff_outlined;
      case 'Health':
        return Icons.local_hospital_outlined;
      case 'Event':
        return Icons.event_note_outlined;
      case 'Income':
        return Icons.payments_outlined;
      default:
        return Icons.swap_horiz_rounded;
    }
  }
}