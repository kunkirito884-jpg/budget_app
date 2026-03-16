import '../models/transaction.dart';
import '../models/category.dart';

class AnalyticsService {
  /// Группируем расходы по категориям
  Map<String, double> expensesByCategory(
    List<FinanceTransaction> transactions,
  ) {
    final Map<String, double> result = {};

    for (final transaction in transactions) {
      if (transaction.category.type == CategoryType.expense) {
        final categoryName = transaction.category.name;

        result[categoryName] =
            (result[categoryName] ?? 0) + transaction.amount;
      }
    }

    return result;
  }

  /// Группируем доходы по категориям
  Map<String, double> incomeByCategory(
    List<FinanceTransaction> transactions,
  ) {
    final Map<String, double> result = {};

    for (final transaction in transactions) {
      if (transaction.category.type == CategoryType.income) {
        final categoryName = transaction.category.name;

        result[categoryName] =
            (result[categoryName] ?? 0) + transaction.amount;
      }
    }

    return result;
  }

  /// Общая сумма (подходит и для доходов и для расходов)
  double totalExpense(Map<String, double> data) {
    double total = 0;

    for (final value in data.values) {
      total += value;
    }

    return total;
  }
}