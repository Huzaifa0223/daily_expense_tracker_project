import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateManager>(context);
    final transactions = appState.transactions;
    final currency = appState.currency;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Transaction History"),
        backgroundColor: Colors.teal,
      ),
      body: transactions.isEmpty
          ? const Center(
        child: Text("No transactions yet."),
      )
          : ListView.builder(
        itemCount: transactions.length,
        itemBuilder: (context, index) {
          final tx = transactions[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Icon(
                tx.isIncome ? Icons.arrow_downward : Icons.arrow_upward,
                color: tx.isIncome ? Colors.green : Colors.red,
              ),
              title: Text("${tx.category} - ${tx.note}"),
              subtitle: Text(
                "${tx.date.day}/${tx.date.month}/${tx.date.year}",
                style: const TextStyle(fontSize: 12),
              ),
              trailing: Text(
                "${tx.isIncome ? '+' : '-'}$currency${tx.amount.toStringAsFixed(2)}",
                style: TextStyle(
                  color: tx.isIncome ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                // Optional: Show dialog to edit later
              },
            ),
          );
        },
      ),
    );
  }
}
