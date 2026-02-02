/// Deposit model - plain Dart class holding deposit data
class DepositModel {
  final double amount;
  final String status;
  final String depositDate;

  DepositModel({
    required this.amount,
    required this.status,
    required this.depositDate,
  });

  factory DepositModel.fromJson(Map<String, dynamic> json) {
    return DepositModel(
      amount: json['amount']?.toDouble() ?? 0.0,
      status: json['status'] ?? '',
      depositDate: json['depositDate'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'amount': amount, 'status': status, 'depositDate': depositDate};
  }
}
