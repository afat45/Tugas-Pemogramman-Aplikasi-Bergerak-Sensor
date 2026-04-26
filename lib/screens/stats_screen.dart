import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas2/constants/app_colors.dart';
import 'package:tugas2/constants/app_strings.dart';
import 'package:tugas2/providers/fitness_provider.dart';
import 'package:tugas2/widgets/line_chart_widget.dart';
import 'package:fl_chart/fl_chart.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({Key? key}) : super(key: key);

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  String _selectedPeriod = 'weekly';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.statsTitle),
        elevation: 0,
      ),
      body: Consumer<FitnessProvider>(
        builder: (context, fitnessProvider, child) {
          // Get data based on selected period
          final data = _selectedPeriod == 'weekly'
              ? fitnessProvider.getWeeklyData()
              : fitnessProvider.getMonthlyData();

          // Prepare chart data
          final stepsSpots = List.generate(
            data.length,
            (index) => FlSpot(index.toDouble(), data[index].steps / 1000),
          );

          final caloriesSpots = List.generate(
            data.length,
            (index) => FlSpot(index.toDouble(), data[index].calories),
          );

          final distanceSpots = List.generate(
            data.length,
            (index) => FlSpot(index.toDouble(), data[index].distance),
          );

          final totalSteps = fitnessProvider.getTotalSteps(data);
          final totalDistance = fitnessProvider.getTotalDistance(data);
          final totalCalories = fitnessProvider.getTotalCalories(data);
          final avgHeartRate = fitnessProvider.getAverageHeartRate(data);

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Page Title
                Text(
                  'Statistik Aktivitas',
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isDark ? AppColors.darkText : AppColors.lightText,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Pantau perkembangan aktivitasmu setiap hari',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                        height: 1.6,
                      ),
                ),
                const SizedBox(height: 28),

                // Period selector - Premium style with FitWoody theme
                Container(
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color:
                          isDark ? AppColors.darkBorder : AppColors.lightBorder,
                      width: 1.2,
                    ),
                    boxShadow: AppColors.softShadow,
                  ),
                  padding: const EdgeInsets.all(6),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildPeriodButton(
                          'Minggu Ini',
                          'weekly',
                          isDark,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _buildPeriodButton(
                          'Bulan Ini',
                          'monthly',
                          isDark,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Summary stats - Premium Grid
                Text(
                  'Ringkasan Data',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _buildSummaryCard(
                      context,
                      'Total Langkah',
                      totalSteps.toString(),
                      Icons.directions_walk,
                      AppColors.lightPrimary,
                    ),
                    _buildSummaryCard(
                      context,
                      'Total Jarak',
                      totalDistance.toStringAsFixed(1),
                      Icons.map,
                      AppColors.lightSecondary,
                    ),
                    _buildSummaryCard(
                      context,
                      'Total Kalori',
                      totalCalories.toStringAsFixed(0),
                      Icons.local_fire_department,
                      Colors.orange,
                    ),
                    _buildSummaryCard(
                      context,
                      'Rata-rata BPM',
                      avgHeartRate.toStringAsFixed(0),
                      Icons.favorite,
                      Colors.red,
                    ),
                  ],
                ),
                const SizedBox(height: 36),

                // Charts section
                Text(
                  'Grafik Aktivitas',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 16),
                // Charts
                LineChartWidget(
                  spots: stepsSpots,
                  title: 'Langkah (ribuan)',
                  yAxisLabel: 'Langkah',
                  color: AppColors.lightPrimary,
                ),
                const SizedBox(height: 28),
                LineChartWidget(
                  spots: caloriesSpots,
                  title: 'Kalori Terbakar',
                  yAxisLabel: 'Kalori',
                  color: Colors.orange,
                ),
                const SizedBox(height: 28),
                LineChartWidget(
                  spots: distanceSpots,
                  title: 'Jarak (km)',
                  yAxisLabel: 'Km',
                  color: AppColors.lightSecondary,
                ),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPeriodButton(
    String label,
    String value,
    bool isDark,
  ) {
    final isSelected = _selectedPeriod == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPeriod = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.lightPrimary
              : (isDark ? AppColors.darkSurface : Colors.transparent),
          borderRadius: BorderRadius.circular(12),
          boxShadow: isSelected ? AppColors.softShadow : null,
        ),
        child: Center(
          child: Text(
            label,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: isSelected ? Colors.white : AppColors.lightTextSecondary,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          width: 1.2,
        ),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
