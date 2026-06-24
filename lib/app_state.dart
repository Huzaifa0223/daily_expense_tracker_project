import 'package:flutter/material.dart';
import 'models/transaction.dart';

class AppStateManager extends ChangeNotifier {
  // Theme and currency settings
  ThemeMode _themeMode = ThemeMode.light;
  String _currency = '\$';

  // User state
  String? _userName;

  // Financial data
  double _balance = 0.0;
  double _monthlyBudget = 0.0;
  final List<TransactionModel> _transactions = [];

  // Getters
  ThemeMode get themeMode => _themeMode;
  String get currency => _currency;
  String? get userName => _userName;
  double get balance => _balance;
  double get monthlyBudget => _monthlyBudget;
  List<TransactionModel> get transactions => List.unmodifiable(_transactions);

  // Toggle between light and dark themes
  void toggleTheme() {
    _themeMode =
    _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  // Change currency and convert all amounts accordingly
  void changeCurrency(String newCurrency) {
    if (newCurrency == _currency) return;

    const usdToPkr = 280.0;
    final factor =
    (newCurrency == '₨' && _currency == '\$') ? usdToPkr : 1 / usdToPkr;

    // Convert existing transactions
    final converted = _transactions.map((tx) {
      return TransactionModel(
        id: tx.id,
        amount: tx.amount * factor,
        category: tx.category,
        date: tx.date,
        note: tx.note,
        isIncome: tx.isIncome,
      );
    }).toList();

    _transactions
      ..clear()
      ..addAll(converted);

    _balance *= factor;
    _monthlyBudget *= factor;
    _currency = newCurrency;

    notifyListeners();
  }

  // Set username
  void setUserName(String? name) {
    _userName = name;
    notifyListeners();
  }

  // Set monthly budget
  void setMonthlyBudget(double value) {
    _monthlyBudget = value;
    notifyListeners();
  }

  // Calculate total expenses for the current month
  double getCurrentMonthExpenses() {
    final now = DateTime.now();
    return _transactions
        .where((tx) =>
    !tx.isIncome &&
        tx.date.month == now.month &&
        tx.date.year == now.year)
        .fold(0.0, (sum, tx) => sum + tx.amount);
  }

  // Add a transaction and update balance
  void addTransaction(TransactionModel tx) {
    _transactions.add(tx);
    if (tx.isIncome) {
      _balance += tx.amount;
    } else {
      _balance -= tx.amount;
    }
    notifyListeners();
  }

  // Update an existing transaction and recalculate balance
  void updateTransaction(int index, TransactionModel updated) {
    final old = _transactions[index];

    if (old.isIncome) {
      _balance -= old.amount;
    } else {
      _balance += old.amount;
    }

    _transactions[index] = updated;

    if (updated.isIncome) {
      _balance += updated.amount;
    } else {
      _balance -= updated.amount;
    }

    notifyListeners();
  }

  // 🔴 Clear all transactions, balance, and budget
  void resetAllData() {
    _transactions.clear();
    _balance = 0.0;
    _monthlyBudget = 0.0;
    notifyListeners();
  }
}
