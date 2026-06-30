class Wallet {
  final int id;
  final String phoneNumber;
  final String code;
  final String email;
  final double balance;
  final String currency;
  final String createdAt;

  Wallet({
    required this.id,
    required this.phoneNumber,
    required this.code,
    required this.email,
    required this.balance,
    required this.currency,
    required this.createdAt,
  });

  factory Wallet.fromJson(Map<String, dynamic> json) {
    return Wallet(
      id: json['id'] ?? 0,
      phoneNumber: json['phoneNumber'] ?? '',
      code: json['code'] ?? '',
      email: json['email'] ?? '',
      balance: (json['balance'] ?? 0).toDouble(),
      currency: json['currency'] ?? 'XOF',
      createdAt: json['createdAt'] ?? '',
    );
  }
}