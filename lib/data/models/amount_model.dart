class AmountModel {
  final double amount;
  final String updatedAt;

  AmountModel({required this.amount, required this.updatedAt});

  factory AmountModel.fromJson(Map<String, dynamic> json) {
    return AmountModel(
      amount: double.tryParse(json['wallet'].toString()) ?? 0,
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
