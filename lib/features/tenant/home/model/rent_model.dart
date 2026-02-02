/// Rent model - plain Dart class holding rent data
class RentModel {
  final double amount;
  final bool isPaid;
  final String dueDate;
  final String month;
  final String year;

  RentModel({
    required this.amount,
    required this.isPaid,
    required this.dueDate,
    required this.month,
    required this.year,
  });

  factory RentModel.fromJson(Map<String, dynamic> json) {
    return RentModel(
      amount: json['amount']?.toDouble() ?? 0.0,
      isPaid: json['isPaid'] ?? false,
      dueDate: json['dueDate'] ?? '',
      month: json['month'] ?? '',
      year: json['year'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'isPaid': isPaid,
      'dueDate': dueDate,
      'month': month,
      'year': year,
    };
  }
}
