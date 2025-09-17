import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:income_expense/db/add.dart';
import 'package:income_expense/model/transaction_model.dart';

class ChartScreen extends StatelessWidget {
  const ChartScreen({super.key, required int userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blueAccent,
        title: const Text(
          "Income & Expense Chart",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: transactionListNotifier,
          builder: (BuildContext context,
              List<TransactionModel> transactionList, Widget? child) {
            double totalIncome = 0;
            double totalExpense = 0;

            for (var tx in transactionList) {
              double amt = double.tryParse(tx.amount) ?? 0;
              if (tx.type == 'Income') {
                totalIncome += amt;
              } else if (tx.type == 'Expense') {
                totalExpense += amt;
              }
            }

            double totalBalance = totalIncome - totalExpense;

            double incomePercent = totalIncome > 0
                ? (totalIncome / (totalIncome + totalExpense)) * 100
                : 0;
            double expensePercent = totalExpense > 0
                ? (totalExpense / (totalIncome + totalExpense)) * 100
                : 0;

            return SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        vertical: 25, horizontal: 20),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue, Colors.blueAccent],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Your Balance",
                          style: TextStyle(color: Colors.white70, fontSize: 16),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "₹${totalBalance.toStringAsFixed(2)}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 300,
                    width: 300,
                    child: PieChart(
                      PieChartData(
                        centerSpaceRadius: 60,
                        sectionsSpace: 2,
                        borderData: FlBorderData(show: false),
                        sections: [
                          PieChartSectionData(
                            value: totalIncome,
                            color: Colors.green,
                            title: "${incomePercent.toStringAsFixed(1)}%",
                            radius: 80,
                            titleStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          PieChartSectionData(
                            value: totalExpense,
                            color: Colors.red,
                            title: "${expensePercent.toStringAsFixed(1)}%",
                            radius: 80,
                            titleStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        _buildSummaryCard(
                          title: "Income",
                          value: "₹${totalIncome.toStringAsFixed(2)}",
                          color: Colors.green,
                          icon: Icons.arrow_upward,
                        ),
                        const SizedBox(height: 10),
                        _buildSummaryCard(
                          title: "Expense",
                          value: "₹${totalExpense.toStringAsFixed(2)}",
                          color: Colors.red,
                          icon: Icons.arrow_downward,
                        ),
                        const SizedBox(height: 10),
                        _buildSummaryCard(
                          title: "Balance",
                          value: "₹${totalBalance.toStringAsFixed(2)}",
                          color: Colors.blueAccent,
                          icon: Icons.account_balance_wallet,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 3,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Text(
          value,
          style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, color: color),
        ),
      ),
    );
  }
}
