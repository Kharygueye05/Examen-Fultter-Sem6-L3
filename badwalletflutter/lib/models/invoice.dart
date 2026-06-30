class Invoice {
  final int id;
  final String reference;
  final String walletCode;
  final String providerName;
  final double amount;
  final String description;
  final String dueDate;
  final bool paid;

  Invoice({
    required this.id,
    required this.reference,
    required this.walletCode,
    required this.providerName,
    required this.amount,
    required this.description,
    required this.dueDate,
    required this.paid,
  });

  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      id: json['id'] ?? 0,
      reference: json['reference'] ?? '',
      walletCode: json['walletCode'] ?? '',
      providerName: json['provider']?['name'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      description: json['description'] ?? '',
      dueDate: json['dueDate'] ?? '',
      paid: json['paid'] ?? false,
    );
  }
}