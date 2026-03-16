import 'package:flutter/material.dart';
import '../services/transaction_service.dart';
import '../services/category_service.dart';
import '../models/category.dart';
import '../widgets/balance_card.dart';
import 'add_transaction_screen.dart';
import 'categories_screen.dart';
import 'analytics_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TransactionService transactionService = TransactionService();
  final CategoryService categoryService = CategoryService();

  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  @override
  Widget build(BuildContext context) {
    final transactions = transactionService.transactions;

    final totalIncome = transactions
        .where((t) => t.category.type == CategoryType.income)
        .fold(0.0, (sum, t) => sum + t.amount);

    final totalExpense = transactions
        .where((t) => t.category.type == CategoryType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Мой бюджет'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        actions: [
          // Кнопка категорий
          IconButton(
            icon: const Icon(Icons.category),
            tooltip: 'Категории',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CategoriesScreen(
                    categoryService: categoryService,
                  ),
                ),
              ).then((_) => setState(() {})); // обновляем категории после возврата
            },
          ),

          // Кнопка аналитики
          IconButton(
            icon: const Icon(Icons.analytics),
            tooltip: 'Аналитика',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AnalyticsScreen(
                    transactionService: transactionService, // передаем сервис
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Баланс с доходами и расходами
          Padding(
            padding: const EdgeInsets.all(16),
            child: BalanceCard(
              balance: transactionService.balance,
              income: totalIncome,
              expense: totalExpense,
            ),
          ),

          // Список транзакций с анимацией
          Expanded(
            child: transactions.isEmpty
                ? const Center(
                    child: Text(
                      'Нет транзакций',
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  )
                : AnimatedList(
                    key: _listKey,
                    initialItemCount: transactions.length,
                    itemBuilder: (context, index, animation) {
                      final t = transactions[index];
                      return _buildAnimatedItem(t, animation);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add),
        onPressed: () async {
          final oldLength = transactions.length;

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddTransactionScreen(
                transactionService: transactionService,
                categoryService: categoryService,
              ),
            ),
          );

          final newLength = transactions.length;
          if (newLength > oldLength) {
            _listKey.currentState?.insertItem(
              newLength - 1,
              duration: const Duration(milliseconds: 400),
            );
            setState(() {});
          }
        },
      ),
    );
  }

  Widget _buildAnimatedItem(transaction, Animation<double> animation) {
    return SizeTransition(
      sizeFactor: animation,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 3,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: transaction.category.type == CategoryType.income
                ? Colors.green
                : Colors.red,
            child: Icon(
              transaction.category.type == CategoryType.income
                  ? Icons.arrow_downward
                  : Icons.arrow_upward,
              color: Colors.white,
            ),
          ),
          title: Text(
            transaction.category.name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            '${transaction.date.day}.${transaction.date.month}.${transaction.date.year} '
            '${transaction.date.hour}:${transaction.date.minute.toString().padLeft(2, '0')}',
          ),
          trailing: Text(
            transaction.amount.toStringAsFixed(2),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: transaction.category.type == CategoryType.income
                  ? Colors.green
                  : Colors.red,
            ),
          ),
        ),
      ),
    );
  }
}
