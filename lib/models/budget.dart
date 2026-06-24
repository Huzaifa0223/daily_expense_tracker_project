class BudgetModel {
  final double amount;
  final DateTime month;

  BudgetModel({
    required this.amount,
    required this.month,
  });

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'month': month.toIso8601String(),
    };
  }

  factory BudgetModel.fromJson(Map<String, dynamic> json) {
    return BudgetModel(
      amount: json['amount'],
      month: DateTime.parse(json['month']),
    );
  }
}
