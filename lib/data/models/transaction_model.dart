class TransactionModel {
  final int id;
  final String categoryName;
  final String? description;
  final double amount;
  final bool isIncome;
  final String date;
  final double? wallet; // المبلغ الإجمالي الحالي

  TransactionModel({
    required this.id,
    required this.categoryName,
    this.description,
    required this.amount,
    required this.isIncome,
    required this.date,
    this.wallet,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] ?? 0,
      categoryName: json['category']?['name'] ?? 'غير محدد',
      description: json['description']?.toString(),
      amount: double.tryParse(json['amount'].toString()) ?? 0.0,
      isIncome: json['type']?.toString().toLowerCase() == 'income' || json['type']?.toString().toLowerCase() == 'input',
      date: json['date']?.toString() ?? '',
      wallet: json['wallet'] != null ? double.tryParse(json['wallet'].toString()) : null,
    );
  }
}
