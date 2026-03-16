import '../models/transaction.dart';
import '../models/category.dart';

class TransactionService {
  final List<FinanceTransaction> _transactions = [];

  List<FinanceTransaction> get transactions => _transactions;

  void addTransaction(FinanceTransaction transaction) {
    _transactions.add(transaction);
  }

  void removeTransaction(FinanceTransaction transaction) {
    _transactions.remove(transaction);
  }

  double get balance {
    double income = 0;
    double expense = 0;

    for (var t in _transactions) {
      if (t.category.type == CategoryType.income) {
        income += t.amount;
      } else {
        expense += t.amount;
      }
    }

    return income - expense;
  }
}

