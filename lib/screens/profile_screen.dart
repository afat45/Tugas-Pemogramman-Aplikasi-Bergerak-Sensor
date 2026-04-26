import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas2/constants/app_colors.dart';
import 'package:tugas2/constants/app_strings.dart';
import 'package:tugas2/providers/theme_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.profileTitle),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile header - Premium style
            Center(
              child: Column(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.lightPrimary.withOpacity(0.15),
                      border: Border.all(
                        color: AppColors.lightPrimary.withOpacity(0.3),
                        width: 2,
                      ),
                      boxShadow: AppColors.mediumShadow,
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 60,
                      color: AppColors.lightPrimary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Pengguna FitWoody',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Pantau kesehatan dan energimu setiap hari',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Settings section
            Text(
              'Pengaturan',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),

            // Theme toggle - Premium style
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  width: 1.2,
                ),
                boxShadow: AppColors.softShadow,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.lightPrimary.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          isDark ? Icons.dark_mode : Icons.light_mode,
                          color: AppColors.lightPrimary,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        isDark ? AppStrings.darkMode : AppStrings.lightMode,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ],
                  ),
                  Switch(
                    value: isDark,
                    onChanged: (value) {
                      context.read<ThemeProvider>().toggleTheme();
                    },
                    activeColor: AppColors.lightPrimary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // App info section
            Text(
              'Tentang Aplikasi',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(24),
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
                children: [
                  _buildInfoRow(
                    context,
                    AppStrings.appName,
                    'FitWoody',
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(height: 1),
                  ),
                  _buildInfoRow(
                    context,
                    AppStrings.version,
                    '1.0.0',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Sensor info
            Text(
              'Sensor Terintegrasi',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(24),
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
                children: [
                  _buildSensorItem(context, 'GPS', 'Lokasi', 'Aktif'),
                  const SizedBox(height: 16),
                  _buildSensorItem(context, 'Pedometer', 'Langkah', 'Aktif'),
                  const SizedBox(height: 16),
                  _buildSensorItem(
                      context, 'Accelerometer', 'Gerakan', 'Aktif'),
                  const SizedBox(height: 16),
                  _buildSensorItem(context, 'Gyroscope', 'Rotasi', 'Aktif'),
                  const SizedBox(height: 16),
                  _buildSensorItem(context, 'Heart Rate', 'Detak Jantung', 'Aktif'),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Data storage info - Premium alert
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.lightSuccess.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.lightSuccess.withOpacity(0.3),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.lightSuccess.withOpacity(0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.lightSuccess.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.shield_outlined,
                      color: AppColors.lightSuccess,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'Data disimpan secara lokal di perangkat Anda',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.lightSuccess,
                            fontWeight: FontWeight.w500,
                            height: 1.5,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.lightPrimary,
              ),
        ),
      ],
    );
  }

  Widget _buildSensorItem(
    BuildContext context,
    String sensorType,
    String sensorInfo,
    String status,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                sensorType,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                sensorInfo,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                      fontWeight: FontWeight.w400,
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.lightSuccess.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColors.lightSuccess.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Text(
            status,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.lightSuccess,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ],
    );
  }
}
