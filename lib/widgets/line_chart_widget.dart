import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:tugas2/constants/app_colors.dart';

class LineChartWidget extends StatelessWidget {
  final List<FlSpot> spots;
  final String title;
  final String yAxisLabel;
  final Color color;

  const LineChartWidget({
    Key? key,
    required this.spots,
    required this.title,
    required this.yAxisLabel,
    this.color = AppColors.lightPrimary,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          width: 1.2,
        ),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 20),
          spots.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Column(
                      children: [
                        Icon(
                          Icons.show_chart,
                          size: 48,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Belum ada data',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                )
              : SizedBox(
                  height: 300,
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: true,
                        horizontalInterval: 1,
                        verticalInterval: 1,
                        getDrawingHorizontalLine: (value) {
                          return FlLine(
                            color: isDark
                                ? AppColors.darkBorder.withOpacity(0.3)
                                : AppColors.lightBorder.withOpacity(0.4),
                            strokeWidth: 0.8,
                          );
                        },
                        getDrawingVerticalLine: (value) {
                          return FlLine(
                            color: isDark
                                ? AppColors.darkBorder.withOpacity(0.3)
                                : AppColors.lightBorder.withOpacity(0.4),
                            strokeWidth: 0.8,
                          );
                        },
                      ),
                      titlesData: FlTitlesData(
                        show: true,
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 30,
                            interval: 1,
                            getTitlesWidget: (value, meta) {
                              return Text(
                                'D${value.toInt()}',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                              );
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            interval: 1,
                            reservedSize: 40,
                            getTitlesWidget: (value, meta) {
                              return Text(
                                '${value.toInt()}',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                              );
                            },
                          ),
                        ),
                      ),
                      borderData: FlBorderData(
                        show: true,
                        border: Border(
                          bottom: BorderSide(
                            color: isDark
                                ? AppColors.darkBorder.withOpacity(0.5)
                                : AppColors.lightBorder.withOpacity(0.5),
                            width: 1.2,
                          ),
                          left: BorderSide(
                            color: isDark
                                ? AppColors.darkBorder.withOpacity(0.5)
                                : AppColors.lightBorder.withOpacity(0.5),
                            width: 1.2,
                          ),
                        ),
                      ),
                      minX: 0,
                      maxX: spots.isNotEmpty ? spots.length.toDouble() - 1 : 10,
                      minY: 0,
                      maxY: spots.isNotEmpty
                          ? spots.map((e) => e.y).reduce((a, b) => a > b ? a : b) *
                              1.1
                          : 100,
                      lineBarsData: [
                        LineChartBarData(
                          spots: spots,
                          isCurved: true,
                          color: color,
                          barWidth: 3,
                          isStrokeCapRound: true,
                          dotData: FlDotData(
                            show: true,
                            getDotPainter: (spot, percent, barData, index) =>
                                FlDotCirclePainter(
                              radius: 5,
                              color: color,
                              strokeWidth: 2,
                              strokeColor: isDark
                                  ? AppColors.darkBackground
                                  : AppColors.lightBackground,
                            ),
                          ),
                          belowBarData: BarAreaData(
                            show: true,
                            color: color.withOpacity(0.12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
