import 'package:flutter/material.dart';
import 'package:income_expense/functions/add.dart';
import 'package:income_expense/model/transaction_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String username = "";

  @override
  void initState() {
    super.initState();
    getall();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString('name') ?? "User";
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Hello, $username 👋',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        elevation: 2,
        automaticallyImplyLeading: false,
      ),
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ValueListenableBuilder(
              valueListenable: transactionListNotifier,
              builder:
                  (context, List<TransactionModel> transactionList, child) {
                double totalIncome = 0;
                double totalExpense = 0;

                for (var tx in transactionList) {
                  double amt = double.tryParse(tx.amount) ?? 0;
                  if (tx.type == 'Income') {
                    totalIncome += amt;
                  } else {
                    totalExpense += amt;
                  }
                }

                double totalBalance = totalIncome - totalExpense;

                return Column(
                  children: [
                    Container(
                      width: screenWidth * 0.9,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                            colors: [Colors.blue, Colors.purple]),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.4),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Total Balance',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.white70,
                                fontWeight: FontWeight.normal),
                          ),
                          const SizedBox(height: 8),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 500),
                            child: Text(
                              '₹ ${totalBalance.toStringAsFixed(2)}',
                              key: ValueKey(totalBalance),
                              style: const TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard('Income', totalIncome,
                              Colors.green, Icons.arrow_upward),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildStatCard('Expense', totalExpense,
                              Colors.red, Icons.arrow_downward),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            const Text('Recent Transactions',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            SizedBox(
              height: screenHeight * 0.5,
              child: ValueListenableBuilder(
                valueListenable: transactionListNotifier,
                builder: (BuildContext ctx,
                    List<TransactionModel> transactionList, Widget? child) {
                  final recentList = transactionList.reversed.take(5).toList();
                  if (recentList.isEmpty) {
                    return const Center(child: Text('No recent transactions'));
                  }
                  return ListView.separated(
                    itemCount: recentList.length,
                    itemBuilder: (context, index) {
                      final data = recentList[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                        elevation: 3,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: data.type == 'Income'
                                ? Colors.green[300]
                                : Colors.red[300],
                            child: Icon(
                              data.type == 'Income'
                                  ? Icons.arrow_upward
                                  : Icons.arrow_downward,
                              color: Colors.white,
                            ),
                          ),
                          title: Text(data.name),
                          subtitle: Text(
                            "${data.type} - ₹${data.amount}",
                            style: TextStyle(
                                color: data.type == 'Income'
                                    ? Colors.green
                                    : Colors.red),
                          ),
                          trailing: Text(data.date,
                              style: const TextStyle(fontSize: 12)),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 8),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
      String title, double amount, Color color, IconData icon) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text(
              '₹ ${amount.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
