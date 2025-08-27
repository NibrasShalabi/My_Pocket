class ExpenseItem {
  final int id;
  final String tittle;
  final String description;
  final double amount;

  ExpenseItem({
    required this.id,
    required this.tittle,
    required this.description,
    required this.amount,
  });

  factory ExpenseItem.fromJson(Map<String, dynamic> json) {
    return ExpenseItem(
      id: json['id'],
      tittle: json['tittle'] ?? '',
      description: json['description'] ?? '',
      amount: double.tryParse(json['amount'].toString()) ?? 0.0,
    );
  }
}
