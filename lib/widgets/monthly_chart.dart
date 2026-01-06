import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/finance_provider.dart';

class MonthlyChart extends StatelessWidget {
  const MonthlyChart({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<FinanceProvider>();

    return BarChart(
      BarChartData(
        barGroups: [
          BarChartGroupData(
            x: 0,
            barRods: [
              BarChartRodData(toY: p.income, color: Colors.green),
              BarChartRodData(toY: p.expense, color: Colors.red),
            ],
          ),
        ],
      ),
    );
  }
}
