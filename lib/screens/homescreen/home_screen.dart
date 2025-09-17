import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:income_expense/db/add.dart';
import 'package:income_expense/model/login_model.dart';
import 'package:income_expense/model/transaction_model.dart';

class HomeScreen extends StatefulWidget {
  final int userId;
  const HomeScreen({super.key, required this.userId});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  LoginModel? _currentUser;
  @override
  void initState() {
    super.initState();
    getAllTransactions(widget.userId);
    loadUser();
  }

  void loadUser() {
    final box = Hive.box<LoginModel>('logins');
    setState(() {
      _currentUser = box.values.firstWhere(
        (u) => u.id == widget.userId,
        orElse: () =>
            LoginModel(name: 'Guest', password: '', email: '', number: ''),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _currentUser == null ? 'hello 👋 ' : 'Hello, ${_currentUser!.name}👋',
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

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildTopCard("Income", totalIncome, Colors.green,
                        Icons.arrow_downward),
                    _buildTopCard("Expense", totalExpense, Colors.red,
                        Icons.arrow_upward),
                    _buildTopCard("Balance", totalBalance, Colors.blue,
                        Icons.account_balance),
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
                        color: Colors.white,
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

  Widget _buildTopCard(
      String title, double amount, Color color, IconData icon) {
    return Expanded(
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 5,
        child: Container(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 6),
              Text(title, style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 6),
              Text(
                '₹ ${amount.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
