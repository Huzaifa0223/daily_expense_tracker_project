import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../app_state.dart';
import '../models/transaction.dart';

class SummaryChartScreen extends StatelessWidget {
  const SummaryChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateManager>(context);
    final List<TransactionModel> transactions = appState.transactions;
    final currency = appState.currency;
    final Map<String, double> categoryTotals = {};

    for (var tx in transactions) {
      if (!tx.isIncome) {
        categoryTotals[tx.category] = (categoryTotals[tx.category] ?? 0) + tx.amount;
      }
    }

    final total = categoryTotals.values.fold(0.0, (sum, val) => sum + val);

    List<PieChartSectionData> chartSections = [];
    List<_LegendItem> legendItems = [];
    int index = 0;

    for (var entry in categoryTotals.entries) {
      final color = Colors.primaries[index % Colors.primaries.length];

      chartSections.add(
        PieChartSectionData(
          title: '', // remove title inside pie
          value: entry.value,
          color: color,
          radius: 60,
        ),
      );

      legendItems.add(
        _LegendItem(
          color: color,
          label: "${entry.key}: $currency${entry.value.toStringAsFixed(0)}",
        ),
      );

      index++;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Summary Chart"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: chartSections.isEmpty
            ? const Center(child: Text("No expense data to show."))
            : Column(
          children: [
            const Text(
              "Expense Breakdown",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: legendItems
                  .map((item) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: item.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(item.label, style: const TextStyle(fontSize: 14)),
                ],
              ))
                  .toList(),
            ),
            const SizedBox(height: 20),
            AspectRatio(
              aspectRatio: 1.2,
              child: PieChart(
                PieChartData(
                  sections: chartSections,
                  sectionsSpace: 2,
                  centerSpaceRadius: 30,
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendItem {
  final Color color;
  final String label;
  _LegendItem({required this.color, required this.label});
}
