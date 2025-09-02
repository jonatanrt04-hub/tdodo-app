import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class KanbanChart extends StatelessWidget {
  final int completed;
  final int pending;
  final int deleted;

  const KanbanChart({
    Key? key,
    required this.completed,
    required this.pending,
    required this.deleted,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final barGroups = [
      BarChartGroupData(
        x: 0,
        barRods: [
          BarChartRodData(toY: completed.toDouble(), color: Colors.green, width: 25)
        ],
      ),
      BarChartGroupData(
        x: 1,
        barRods: [
          BarChartRodData(toY: pending.toDouble(), color: Colors.orange, width: 25)
        ],
      ),
      BarChartGroupData(
        x: 2,
        barRods: [
          BarChartRodData(toY: deleted.toDouble(), color: Colors.red, width: 25)
        ],
      ),
    ];

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: ([
          completed.toDouble(),
          pending.toDouble(),
          deleted.toDouble()
        ].reduce((a, b) => a > b ? a : b)) + 2,
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (double value, TitleMeta meta) {
                switch (value.toInt()) {
                  case 0:
                    return const Text('Completed');
                  case 1:
                    return const Text('Pending');
                  case 2:
                    return const Text('Deleted');
                  default:
                    return const Text('');
                }
              },
              reservedSize: 42,
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, reservedSize: 40),
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: barGroups,
        gridData: FlGridData(show: false),
      ),
    );
  }
}
