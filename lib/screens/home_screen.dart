import 'package:flutter/material.dart';
import '../widgets/atm_card.dart'; // Pastikan ini sudah diupdate untuk dark mode
import '../widgets/transaction_item.dart'; // Pastikan ini sudah diupdate untuk dark mode
import '../models/transaction.dart';
import '../widgets/grid_menu_item.dart'; // Pastikan ini sudah diupdate untuk dark mode

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionModel('Coffee Shop', '-Rp35.000', 'Food'),
      TransactionModel('Grab Ride', '-Rp25.000', 'Travel'),
      TransactionModel('Gym Membership', '-Rp150.000', 'Health'),
      TransactionModel('Movie Ticket', '-Rp60.000', 'Event'),
      TransactionModel('Salary', '+Rp5.000.000', 'Income'),
    ];

    // Warna yang akan sering digunakan
    const Color primaryDarkColor = Colors.black; // Latar belakang utama
    const Color accentColor = Colors.amberAccent; // Warna aksen
    const Color textColor = Colors.white; // Warna teks

    return Scaffold(
      backgroundColor: primaryDarkColor,
      appBar: AppBar(
        backgroundColor: primaryDarkColor, // AppBar juga hitam
        elevation: 0, // Menghilangkan bayangan
        title: const Text('Finance Mate', style: TextStyle(color: textColor)),
        centerTitle: true,
        // Tambahkan ikon di AppBar jika ingin seperti Gambar 1 (opsional)
        // leading: IconButton(icon: const Icon(Icons.menu, color: textColor), onPressed: () {}),
        // actions: [
        //   IconButton(icon: const Icon(Icons.notifications_none, color: textColor), onPressed: () {}),
        //   IconButton(icon: const Icon(Icons.more_vert, color: textColor), onPressed: () {}),
        // ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === BAGIAN BARU: Header dengan Total Balance ===
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Hello,',
                      style: TextStyle(fontSize: 14, color: textColor),
                    ),
                    Text(
                      'Reni',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: textColor),
                    ),
                  ],
                ),
                CircleAvatar(
                  radius: 24,
                  backgroundColor: accentColor.withOpacity(0.2),
                  child: const Icon(Icons.person, color: accentColor),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Total Balance
            const Text(
              'Total Balance',
              style: TextStyle(fontSize: 14, color: textColor),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Rp1.135.784.100',
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: textColor),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Transfer', // Atau ikon seperti di Gbr 1
                    style: TextStyle(color: accentColor, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ===== My Cards (ATM Cards) =====
            Text(
              'My Cards',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textColor),
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 180, // Tinggi disesuaikan agar tidak terlalu besar
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  AtmCard(
                    bankName: 'Bank BCA',
                    cardNumber: '**** 2345',
                    balance: 'Rp125.200.000',
                    color1: Color(0xFF1A237E), // Biru gelap
                    color2: Color.fromARGB(255, 19, 19, 19), // Biru terang
                  ),
                  AtmCard(
                    bankName: 'Bank Syariah',
                    cardNumber: '**** 8765',
                    balance: 'Rp22.930.000',
                    color1: Color.fromARGB(255, 250, 217, 34), // Hijau gelap
                    color2: Color.fromARGB(255, 0, 0, 0), // Hijau terang
                  ),
                  AtmCard(
                    bankName: 'Bank Mandiri',
                    cardNumber: '**** 8765',
                    balance: 'Rp987.654.100',
                    color1: Color(0xFFD32F2F), // Merah gelap
                    color2: Color.fromARGB(255, 0, 0, 0), // Merah terang
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ===== Quick Access / Grid Menu (Diubah menjadi Row dengan ikon kecil) =====
            const Text(
              'Quick Access',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textColor),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildQuickAccessItem(Icons.qr_code_scanner, 'Scan', accentColor),
                _buildQuickAccessItem(Icons.arrow_upward, 'Send', accentColor),
                _buildQuickAccessItem(Icons.arrow_downward, 'Receive', accentColor),
                _buildQuickAccessItem(Icons.payment, 'Pay', accentColor),
              ],
            ),


            const SizedBox(height: 24),

            // ===== Recent Transactions =====
            Text(
              'Recent Transactions',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textColor),
            ),
            const SizedBox(height: 8),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return TransactionItem(transaction: transactions[index]);
              },
            ),
          ],
        ),
      ),
    );
  }

  // Helper Widget untuk Quick Access
  Widget _buildQuickAccessItem(IconData icon, String label, Color iconColor) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}