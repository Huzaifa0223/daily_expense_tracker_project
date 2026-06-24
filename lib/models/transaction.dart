class TransactionModel {
  final String id;
  final double amount;
  final String category;
  final DateTime date;
  final String note;
  final bool isIncome;

  TransactionModel({
    required this.id,
    required this.amount,
    required this.category,
    required this.date,
    required this.note,
    this.isIncome = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
      'note': note,
      'isIncome': isIncome,
    };
  }

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      amount: json['amount'],
      category: json['category'],
      date: DateTime.parse(json['date']),
      note: json['note'],
      isIncome: json['isIncome'] ?? false,
    );
  }
}
