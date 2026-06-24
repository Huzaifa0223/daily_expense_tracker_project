import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../models/transaction.dart';
import 'package:intl/intl.dart';

class CategoryFilterScreen extends StatefulWidget {
  const CategoryFilterScreen({super.key});

  @override
  State<CategoryFilterScreen> createState() => _CategoryFilterScreenState();
}

class _CategoryFilterScreenState extends State<CategoryFilterScreen> {
  final List<String> allCategories = [
    'Food',
    'Bills',
    'Shopping',
    'Transport',
    'Travel',
    'Entertainment',
    'Others',
  ];

  final List<String> allMonths = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  Set<String> selectedCategories = {};
  String selectedMonth = DateFormat.MMMM().format(DateTime.now());

  List<TransactionModel> filteredTransactions = [];

  void _applyFilter(AppStateManager appState) {
    final allTransactions = appState.transactions;

    final List<TransactionModel> result = allTransactions.where((tx) {
      final matchesCategory =
          selectedCategories.isEmpty || selectedCategories.contains(tx.category);
      final matchesMonth = DateFormat.MMMM().format(tx.date) == selectedMonth;
      return matchesCategory && matchesMonth;
    }).toList();

    setState(() {
      filteredTransactions = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateManager>(context);
    final currency = appState.currency;

    return Scaffold(
      appBar: AppBar(title: const Text("Category Filter")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Select Category", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: allCategories.map((cat) {
                return FilterChip(
                  label: Text(cat),
                  selected: selectedCategories.contains(cat),
                  onSelected: (bool selected) {
                    setState(() {
                      if (selected) {
                        selectedCategories.add(cat);
                      } else {
                        selectedCategories.remove(cat);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            const Text("Select Month", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            DropdownButton<String>(
              value: selectedMonth,
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedMonth = value;
                  });
                }
              },
              items: allMonths
                  .map((month) =>
                  DropdownMenuItem(value: month, child: Text(month)))
                  .toList(),
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () => _applyFilter(appState),
                child: const Text("Apply Filter"),
              ),
            ),
            const SizedBox(height: 20),
            if (filteredTransactions.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: filteredTransactions.length,
                  itemBuilder: (ctx, index) {
                    final tx = filteredTransactions[index];
                    return Card(
                      child: ListTile(
                        title: Text(tx.category),
                        subtitle: Text(DateFormat.yMMMd().format(tx.date)),
                        trailing: Text(
                          '${tx.isIncome ? '+' : '-'} $currency${tx.amount.toStringAsFixed(2)}',
                          style: TextStyle(
                            color: tx.isIncome ? Colors.green : Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              )
            else
              const Padding(
                padding: EdgeInsets.only(top: 30),
                child: Center(child: Text("No transactions found.")),
              ),
          ],
        ),
      ),
    );
  }
}
