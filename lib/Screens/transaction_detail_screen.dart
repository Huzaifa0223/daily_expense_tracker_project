import 'package:flutter/material.dart';

class TransactionDetailScreen extends StatelessWidget {
  const TransactionDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Replace with dynamic transaction data
    return Scaffold(
      appBar: AppBar(title: const Text("Transaction Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Amount: \$50", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Divider(height: 30),
                Text("Category: Food", style: TextStyle(fontSize: 16)),
                SizedBox(height: 10),
                Text("Date: 12 June 2025", style: TextStyle(fontSize: 16)),
                SizedBox(height: 10),
                Text("Note: Dinner with friends", style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
