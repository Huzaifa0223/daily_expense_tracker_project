import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../models/transaction.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateManager>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              "Welcome Back${appState.userName != null ? ', ${appState.userName}!' : '!'}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Card(
              color: isDark ? Colors.grey[900] : Colors.teal.shade100,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: ListTile(
                title: Text(
                  "Balance",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                subtitle: Text(
                  "${appState.currency}${appState.balance.toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
                trailing: Icon(Icons.account_balance_wallet,
                  color: isDark ? Colors.teal.shade200 : Colors.teal.shade700),
              ),
            ),
            const SizedBox(height: 10),

            ElevatedButton.icon(
              icon: const Icon(Icons.add_circle),
              label: const Text("Add Funds"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () => _showAddFundsDialog(context),
            ),

            const SizedBox(height: 30),
            const Text("Navigation", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              icon: const Icon(Icons.add),
              label: const Text("Add Transaction"),
              onPressed: () {
                Navigator.pushNamed(context, '/add-transaction');
              },
            ),
            const SizedBox(height: 10),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              icon: const Icon(Icons.history),
              label: const Text("Transaction History"),
              onPressed: () {
                Navigator.pushNamed(context, '/history');
              },
            ),
            const SizedBox(height: 10),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              icon: const Icon(Icons.pie_chart),
              label: const Text("Summary Chart"),
              onPressed: () {
                Navigator.pushNamed(context, '/summary-chart');
              },
            ),
            const SizedBox(height: 10),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              icon: const Icon(Icons.filter_list),
              label: const Text("Category Filter"),
              onPressed: () {
                Navigator.pushNamed(context, '/category-filter');
              },
            ),
            const SizedBox(height: 10),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              icon: const Icon(Icons.account_balance),
              label: const Text("Budget Settings"),
              onPressed: () {
                Navigator.pushNamed(context, '/budget');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddFundsDialog(BuildContext context) {
    final amountController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Add Funds"),
          content: TextField(
            controller: amountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Enter amount"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                final amount = double.tryParse(amountController.text.trim()) ?? 0;
                if (amount > 0) {
                  final appState = Provider.of<AppStateManager>(context, listen: false);
                  appState.addTransaction(TransactionModel(
                    id: DateTime.now().toIso8601String(),
                    amount: amount,
                    category: "Deposit",
                    date: DateTime.now(),
                    note: "Manual deposit",
                    isIncome: true,
                  ));
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Funds added successfully")),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }
}
