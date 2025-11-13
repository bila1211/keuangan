import 'package:flutter/material.dart';
import '../widgets/atm_card.dart';
import '../widgets/grid_menu_item.dart';
import '../widgets/transaction_item.dart';
import '../models/transaction.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionModel('Coffee Shop', '-Rp35.000', 'Food', DateTime.now()),
      TransactionModel('Grab Ride', '-Rp25.000', 'Travel', DateTime.now()),
      TransactionModel(
          'Gym Membership', '-Rp150.000', 'Health', DateTime.now()),
      TransactionModel('Movie Ticket', '-Rp60.000', 'Event', DateTime.now()),
      TransactionModel('Salary', '+Rp5.000.000', 'Income', DateTime.now()),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // ================= Header Section =================
            Container(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF43CEA2), Color(0xFF185A9D)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Finance Mate Pro',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.search, color: Colors.white),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.notifications_none,
                                color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  const Text(
                    'Total Balance',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Rp 12.500.000',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            // ================= My Cards =================
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: const Text(
                'My Cards',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 190,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 16),
                children: const [
                  AtmCard(
                    bankName: 'bank MANDIRI',
                    cardNumber: '**** 1234',
                    balance: 'Rp8.200.000',
                    color1: Color(0xFF185A9D),
                    color2: Color(0xFF43CEA2),
                  ),
                  AtmCard(
                    bankName: 'bank MEGA',
                    cardNumber: '**** 5678',
                    balance: 'Rp6.350.000',
                    // 🔵 Warna BCA diubah jadi biru langit
                    color1: Color(0xFF64B5F6), // biru langit muda
                    color2: Color(0xFF1976D2), // biru sedikit lebih gelap
                  ),
                  AtmCard(
                    bankName: 'bank BNI',
                    cardNumber: '**** 9012',
                    balance: 'Rp3.300.000',
                    color1: Color(0xFF1565C0),
                    color2: Color(0xFF42A5F5),
                  ),
                ],
              ),
            ),

            // ================= Quick Access Menu =================
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
              child: const Text(
                'Quick Access',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: const [
                GridMenuItem(icon: Icons.local_hospital, label: 'Health'),
                GridMenuItem(icon: Icons.travel_explore, label: 'Travel'),
                GridMenuItem(icon: Icons.fastfood, label: 'Food'),
                GridMenuItem(icon: Icons.event, label: 'Event'),
                GridMenuItem(icon: Icons.payments, label: 'Top Up'),
                GridMenuItem(icon: Icons.savings, label: 'Invest'),
                GridMenuItem(icon: Icons.receipt_long, label: 'Bills'),
                GridMenuItem(icon: Icons.more_horiz, label: 'More'),
              ],
            ),

            // ================= Recent Transactions =================
            Container(
              margin: const EdgeInsets.fromLTRB(16, 24, 16, 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFe0f7fa), Color(0xFFf3e5f5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recent Transactions',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: transactions.length,
                    separatorBuilder: (_, __) =>
                        const Divider(height: 8, color: Colors.white24),
                    itemBuilder: (context, index) {
                      return TransactionItem(transaction: transactions[index]);
                    },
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
