import 'category.dart';

class FinanceTransaction {
  final double amount;
  final Category category;
  final DateTime date;

  FinanceTransaction({
    required this.amount,
    required this.category,
    required this.date,
  });
}

