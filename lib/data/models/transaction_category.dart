class TransactionCategoryModel {
  final String title;
  final double amount;
  final bool isIncome;
  final String id;
  final String name;
  final String? note;

  TransactionCategoryModel({
    required this.title,
    required this.amount,
    required this.isIncome,
    required this.id, required this.name,
    this.note,
  });

  factory TransactionCategoryModel.fromJson(Map<String, dynamic> json) {
    return TransactionCategoryModel(
      title: json['category']?['name'] ?? json['title'] ?? 'غير معروف',
      amount: double.tryParse(json['amount'].toString()) ?? 0.0,
      isIncome: json['type'] == 'input' || json['type'] == 'income',
      note: json['description'],
      id: json['id'],
      name: json['name'],
    );
  }
}
