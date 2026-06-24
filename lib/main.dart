import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_state.dart';

import 'Screens/login_screen.dart';
import 'Screens/dashboard_screen.dart';
import 'Screens/add_transaction_screen.dart';
import 'Screens/history_screen.dart';
import 'Screens/transaction_detail_screen.dart';
import 'Screens/category_filter_screen.dart';
import 'Screens/budget_screen.dart';
import 'Screens/settings_screen.dart';
import 'Screens/summary_chart_screen.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (_) => AppStateManager(),
    child: const ExpenseTrackerApp(),
  ));
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateManager>(context);

    return MaterialApp(
      title: 'Daily Expense Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.teal.shade50,
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.teal,
        brightness: Brightness.dark,
      ),
      themeMode: appState.themeMode,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/add-transaction': (context) => const AddTransactionScreen(),
        '/history': (context) => const HistoryScreen(),
        '/transaction-detail': (context) => const TransactionDetailScreen(),
        '/category-filter': (context) => const CategoryFilterScreen(),
        '/budget': (context) => const BudgetScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/summary-chart': (context) => const SummaryChartScreen(),
      },
    );
  }
}
