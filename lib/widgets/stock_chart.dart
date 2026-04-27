import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class StockChart extends StatelessWidget {
  final List<double> chartData;

  const StockChart({super.key, required this.chartData});

  @override
  Widget build(BuildContext context) {
    final spots = List.generate(
      chartData.length,
      (idx) => FlSpot(idx.toDouble(), chartData[idx]),
    );

    return Column(
      children: [
        SizedBox(
          height: 160,
          child: LineChart(
            LineChartData(
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: const FlTitlesData(show: false),
              lineTouchData: const LineTouchData(enabled: false),
              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  isCurved: true,
                  curveSmoothness: 0.4,
                  color: Colors.green,
                  barWidth: 2,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(show: true, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: ['1D', '1H', '1M', '3M', '6M', '1Y', 'All'].map((tab) {
            final isActive = tab == '1H';
            return Text(
              tab,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
                color: isActive ? Color(0xff4B43FA) : Colors.grey,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
