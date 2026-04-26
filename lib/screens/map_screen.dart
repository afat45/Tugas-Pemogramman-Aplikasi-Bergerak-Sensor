import 'package:flutter/material.dart';
import 'package:tugas2/constants/app_colors.dart';
import 'package:tugas2/constants/app_strings.dart';
import 'package:tugas2/services/location_service.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final LocationService _locationService = LocationService();
  double? _latitude;
  double? _longitude;
  double? _speed;
  double? _altitude;
  String _status = 'Menunggu lokasi...';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    setState(() => _isLoading = true);

    try {
      final location = await _locationService.getCurrentLocation();

      if (location != null) {
        setState(() {
          _latitude = location.latitude;
          _longitude = location.longitude;
          _speed = location.speed;
          _altitude = location.altitude;
          _status = 'Lokasi berhasil didapat';
        });
      } else {
        setState(() {
          _status = 'Gagal mendapatkan lokasi. Periksa izin lokasi.';
        });
      }
    } catch (e) {
      setState(() {
        _status = 'Error: $e';
      });
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.mapTitle),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Page title and subtitle
            Text(
              'Lokasi & Sensor',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? AppColors.darkText
                        : AppColors.lightText,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Pantau data sensor dan lokasi real-time Anda',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
            ),
            const SizedBox(height: 28),
            // Map placeholder - Premium style
            Container(
              width: double.infinity,
              height: 320,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  width: 1.2,
                ),
                boxShadow: AppColors.softShadow,
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.map,
                      size: 72,
                      color: AppColors.lightPrimary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Integrasi Map',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Google Maps akan ditampilkan di sini',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Location info
            Text(
              'Informasi Lokasi',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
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
                  if (_isLoading)
                    const SizedBox(
                      height: 120,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildInfoRow(context, 'Status', _status),
                        if (_latitude != null) ...[
                          const SizedBox(height: 16),
                          _buildInfoRow(
                            context,
                            'Latitude',
                            _latitude!.toStringAsFixed(6),
                          ),
                        ],
                        if (_longitude != null) ...[
                          const SizedBox(height: 16),
                          _buildInfoRow(
                            context,
                            'Longitude',
                            _longitude!.toStringAsFixed(6),
                          ),
                        ],
                        if (_altitude != null) ...[
                          const SizedBox(height: 16),
                          _buildInfoRow(
                            context,
                            'Altitude',
                            '${_altitude!.toStringAsFixed(2)} m',
                          ),
                        ],
                        if (_speed != null) ...[
                          const SizedBox(height: 16),
                          _buildInfoRow(
                            context,
                            'Kecepatan',
                            '${(_speed! * 3.6).toStringAsFixed(2)} km/h',
                          ),
                        ],
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Refresh button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _getCurrentLocation,
                child: const Text('Perbarui Lokasi'),
              ),
            ),
            const SizedBox(height: 28),

            // Sensor info (Gyro, Accelerometer) - Premium style
            Container(
              width: double.infinity,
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
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.lightPrimary.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.sensors,
                          color: AppColors.lightPrimary,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sensor Gyroscope',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Data sensor gyroscope ditampilkan di dashboard',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.lightTextSecondary,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: isDark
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
}
