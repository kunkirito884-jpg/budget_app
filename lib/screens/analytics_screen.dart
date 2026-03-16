import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/analytics_service.dart';
import '../services/transaction_service.dart';
import '../models/transaction.dart';
// import '../models/category.dart';

class AnalyticsScreen extends StatelessWidget {
  final TransactionService transactionService;

  const AnalyticsScreen({
    super.key,
    required this.transactionService,
  });

  @override
  Widget build(BuildContext context) {
    final List<FinanceTransaction> transactions =
        transactionService.transactions;

    final analytics = AnalyticsService();

    // Расходы
    final expensesByCategory =
        analytics.expensesByCategory(transactions);
    final totalExpense =
        analytics.totalExpense(expensesByCategory);

    // Доходы
    final incomeByCategory =
        analytics.incomeByCategory(transactions);
    final totalIncome =
        analytics.totalExpense(incomeByCategory);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Финансовая аналитика'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: (expensesByCategory.isEmpty &&
              incomeByCategory.isEmpty)
          ? const Center(
              child: Text(
                'Нет данных для аналитики',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  if (incomeByCategory.isNotEmpty)
                    _buildAnalyticsBlock(
                      title: 'Доходы',
                      data: incomeByCategory,
                      total: totalIncome,
                      mainColor: Colors.green,
                    ),

                  if (expensesByCategory.isNotEmpty)
                    _buildAnalyticsBlock(
                      title: 'Расходы',
                      data: expensesByCategory,
                      total: totalExpense,
                      mainColor: Colors.red,
                    ),
                ],
              ),
            ),
    );
  }

  Widget _buildAnalyticsBlock({
    required String title,
    required Map<String, double> data,
    required double total,
    required Color mainColor,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),
          const SizedBox(height: 16),

          // Диаграмма
          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                sections: data.entries.map((entry) {
                  final percent = entry.value / total * 100;

                  final color = Colors.primaries[
                      data.keys.toList().indexOf(entry.key) %
                          Colors.primaries.length];

                  return PieChartSectionData(
                    value: entry.value,
                    title: '${percent.toStringAsFixed(1)}%',
                    radius: 60,
                    color: color,
                    titleStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  );
                }).toList(),
                sectionsSpace: 2,
                centerSpaceRadius: 40,
              ),
              swapAnimationDuration:
                  const Duration(milliseconds: 800),
              swapAnimationCurve: Curves.easeOut,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            'Всего: ${total.toStringAsFixed(2)} сом',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          // Список категорий
          ...data.entries.map((entry) {
            final percent = entry.value / total * 100;

            return ListTile(
              title: Text(entry.key),
              trailing: Text(
                '${entry.value.toStringAsFixed(2)} сом '
                '(${percent.toStringAsFixed(1)}%)',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}