import 'package:flutter/material.dart';
import 'package:tugas2/constants/app_colors.dart';

class ActivityLevel extends StatelessWidget {
  final double level; // 0-100
  final String status;

  const ActivityLevel({
    Key? key,
    required this.level,
    required this.status,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activityColor = _getActivityColor(level);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Aktivitas Mingguan',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: activityColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${level.toStringAsFixed(0)}%',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: activityColor,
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
            value: level / 100,
            minHeight: 12,
            backgroundColor: isDark
                ? AppColors.darkBorder.withOpacity(0.5)
                : AppColors.lightBorder.withOpacity(0.5),
            valueColor: AlwaysStoppedAnimation<Color>(activityColor),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          status,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: activityColor,
                fontWeight: FontWeight.w500,
              ),
        ),
      ],
    );
  }

  Color _getActivityColor(double level) {
    if (level < 25) return Colors.grey;
    if (level < 50) return Colors.blue;
    if (level < 75) return Colors.orange;
    return AppColors.lightPrimary;
  }
}
