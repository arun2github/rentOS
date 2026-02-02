/// Payment model - plain Dart class holding payment data
class PaymentModel {
  final String id;
  final double amount;
  final String month;
  final String year;
  final bool isPaid;
  final String? paidDate;
  final String dueDate;
  final String? transactionId;

  PaymentModel({
    required this.id,
    required this.amount,
    required this.month,
    required this.year,
    required this.isPaid,
    this.paidDate,
    required this.dueDate,
    this.transactionId,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'] ?? '',
      amount: json['amount']?.toDouble() ?? 0.0,
      month: json['month'] ?? '',
      year: json['year'] ?? '',
      isPaid: json['isPaid'] ?? false,
      paidDate: json['paidDate'],
      dueDate: json['dueDate'] ?? '',
      transactionId: json['transactionId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'month': month,
      'year': year,
      'isPaid': isPaid,
      'paidDate': paidDate,
      'dueDate': dueDate,
      'transactionId': transactionId,
    };
  }
}
