import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ExpensePieChart extends StatelessWidget {
  final Map<String, double> data;

  const ExpensePieChart({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final total = data.values.fold(0.0, (sum, v) => sum + v);

    return SizedBox(
      height: 220,
      child: PieChart(
        PieChartData(
          sectionsSpace: 2,
          centerSpaceRadius: 40,
          sections: data.entries.map((e) {
            final percent = e.value / total * 100;

            return PieChartSectionData(
              value: e.value,
              title: '${percent.toStringAsFixed(1)}%',
              radius: 70,
              titleStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              color: _getColor(e.key),
            );
          }).toList(),
        ),
      ),
    );
  }

  Color _getColor(String key) {
    final colors = [
      Colors.red,
      Colors.orange,
      Colors.blue,
      Colors.purple,
      Colors.green,
      Colors.teal,
      Colors.brown,
    ];

    return colors[key.hashCode % colors.length];
  }
}
