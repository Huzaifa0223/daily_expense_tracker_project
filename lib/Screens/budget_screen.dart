import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  late TextEditingController _budgetController;
  bool _hasShownOverBudgetDialog = false;

  @override
  void initState() {
    super.initState();
    final currentBudget =
        Provider.of<AppStateManager>(context, listen: false).monthlyBudget;
    _budgetController =
        TextEditingController(text: currentBudget.toStringAsFixed(0));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final appState = Provider.of<AppStateManager>(context);
    final double budget = appState.monthlyBudget;
    final double spent = appState.getCurrentMonthExpenses();

    if (!_hasShownOverBudgetDialog && budget > 0 && spent > budget) {
      _hasShownOverBudgetDialog = true;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Budget Exceeded"),
            content: const Text(
              "You have exceeded your monthly budget. Please review your expenses.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ],
          ),
        );
      });
    }
  }

  @override
  void dispose() {
    _budgetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateManager>(context);
    final double budget = appState.monthlyBudget;
    final double spent = appState.getCurrentMonthExpenses();
    final double remaining = (budget - spent).clamp(0, budget);
    final double percentUsed =
    budget > 0 ? (spent / budget).clamp(0.0, 1.0) : 0.0;
    final currency = appState.currency;

    final bool isOverBudget = spent > budget;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Budget Settings"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Set Monthly Budget", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            TextField(
              controller: _budgetController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Amount ($currency)",
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final value = double.tryParse(_budgetController.text.trim()) ?? 0;
                if (value > 0) {
                  appState.setMonthlyBudget(value);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Budget saved")),
                  );
                  setState(() => _hasShownOverBudgetDialog = false);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text("Save Budget"),
            ),
            const SizedBox(height: 30),
            const Text("This Month's Budget Usage",
                style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: percentUsed > 1 ? 1 : percentUsed,
              minHeight: 20,
              color: isOverBudget ? Colors.red : Colors.teal,
              backgroundColor: isOverBudget
                  ? Colors.red.shade100
                  : Colors.teal.shade100,
            ),
            const SizedBox(height: 10),
            Text(
              "Spent: $currency${spent.toStringAsFixed(0)} / $currency${budget.toStringAsFixed(0)}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(
              "Remaining: $currency${remaining.toStringAsFixed(0)}",
              style: TextStyle(
                fontSize: 16,
                color: isOverBudget ? Colors.red : Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
