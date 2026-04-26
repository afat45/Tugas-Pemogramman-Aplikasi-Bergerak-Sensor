import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas2/constants/app_colors.dart';
import 'package:tugas2/constants/app_strings.dart';
import 'package:tugas2/providers/fitness_provider.dart';
import 'package:tugas2/providers/theme_provider.dart';
import 'package:tugas2/widgets/activity_level.dart';
import 'package:tugas2/widgets/progress_ring.dart';
import 'package:tugas2/widgets/stat_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FitnessProvider>().loadTodayData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.homeTitle),
        elevation: 0,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.accentLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                color: AppColors.lightPrimary,
              ),
              onPressed: () {
                context.read<ThemeProvider>().toggleTheme();
              },
            ),
          ),
        ],
      ),
      body: Consumer<FitnessProvider>(
        builder: (context, fitnessProvider, child) {
          final todayData = fitnessProvider.todayData;

          if (fitnessProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (todayData == null) {
            return const Center(child: Text(AppStrings.noData));
          }

          return RefreshIndicator(
            onRefresh: () => fitnessProvider.loadTodayData(),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting section
                  Text(
                    'Selamat Datang',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          color: isDark
                              ? AppColors.darkText
                              : AppColors.lightText,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Dengarkan tubuhmu dan raih yang terbaik',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                          height: 1.6,
                        ),
                  ),
                  const SizedBox(height: 28),

                  // Today's Readiness Section - FitWoody Style
                  Container(
                    padding: const EdgeInsets.all(20),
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
                          'Status Hari Ini',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.lightTextSecondary,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.5,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Siap Beraksi',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.lightSecondary,
                                      ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightSuccess.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Tingkat energi tinggi',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          color: AppColors.lightSuccess,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.lightSuccess.withOpacity(0.1),
                                border: Border.all(
                                  color: AppColors.lightSuccess.withOpacity(0.3),
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  '85%',
                                  style:
                                      Theme.of(context).textTheme.titleLarge?.copyWith(
                                            color: AppColors.lightSuccess,
                                            fontWeight: FontWeight.w700,
                                          ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Adaptive Daily Goal
                  Container(
                    padding: const EdgeInsets.all(20),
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Target Hari Ini',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.lightTertiary.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'Adaptif',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.lightTertiary,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: LinearProgressIndicator(
                            value: 0.68,
                            minHeight: 10,
                            backgroundColor: isDark
                                ? AppColors.darkBorder
                                : AppColors.lightBorder.withOpacity(0.6),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.lightPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '8.200 dari 12.000 langkah',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.lightTextSecondary,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Main progress ring
                  Center(
                    child: Column(
                      children: [
                        ProgressRing(
                          progress: (todayData.steps / 10000 * 100)
                              .clamp(0, 100),
                          title: AppStrings.steps,
                          value: todayData.steps.toString(),
                          unit: AppStrings.steps_unit,
                          color: AppColors.lightPrimary,
                        ),
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.lightPrimary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.lightPrimary.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            'Target hari ini: 10.000 langkah',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: AppColors.lightPrimary,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Activity level section
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: isDark
                            ? AppColors.darkBorder
                            : AppColors.lightBorder,
                        width: 1.2,
                      ),
                      boxShadow: AppColors.softShadow,
                    ),
                    child: ActivityLevel(
                      level: 45,
                      status: 'Aktivitas Sedang',
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Quick stats section header
                  Text(
                    AppStrings.todayActivity,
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
                      StatCard(
                        title: AppStrings.distance,
                        value: todayData.distance.toStringAsFixed(2),
                        unit: AppStrings.km,
                        icon: Icons.location_on,
                        color: AppColors.lightSecondary,
                      ),
                      StatCard(
                        title: AppStrings.calories,
                        value: todayData.calories.toStringAsFixed(0),
                        unit: AppStrings.kcal,
                        icon: Icons.local_fire_department,
                        color: Colors.orange,
                      ),
                      StatCard(
                        title: AppStrings.heartRate,
                        value: todayData.heartRate.toStringAsFixed(0),
                        unit: AppStrings.bpm,
                        icon: Icons.favorite,
                        color: Colors.red,
                      ),
                      StatCard(
                        title: AppStrings.sleep,
                        value: (todayData.sleepDuration / 60).toStringAsFixed(1),
                        unit: AppStrings.hours,
                        icon: Icons.bedtime,
                        color: Colors.indigo,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
