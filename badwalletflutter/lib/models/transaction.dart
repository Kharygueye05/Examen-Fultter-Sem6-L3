class Transaction {
  final int id;
  final String transactionType;
  final double amount;
  final double? fee;
  final String description;
  final String? senderPhone;
  final String? receiverPhone;
  final String createdAt;

  Transaction({
    required this.id,
    required this.transactionType,
    required this.amount,
    this.fee,
    required this.description,
    this.senderPhone,
    this.receiverPhone,
    required this.createdAt,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] ?? 0,
      transactionType: json['transactionType'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      fee: json['fee']?.toDouble(),
      description: json['description'] ?? '',
      senderPhone: json['senderPhone'],
      receiverPhone: json['receiverPhone'],
      createdAt: json['createdAt'] ?? '',
    );
  }

  bool get isDeposit => transactionType == 'DEPOSIT';
  bool get isWithdrawal => transactionType == 'WITHDRAWAL';
  bool get isTransfer => transactionType == 'TRANSFER';
  bool get isPayment => transactionType == 'PAYMENT';
  
  bool get isIncoming => isDeposit || (isTransfer && receiverPhone != null);
  bool get isOutgoing => isWithdrawal || isTransfer || isPayment;
}